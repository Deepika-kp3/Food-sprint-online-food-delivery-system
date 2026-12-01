package com.food.servlets;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import com.tap.DaoImpl.UserDaoImpl;
import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/forgotPassword")
public class ForgotPasswordServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        resp.sendRedirect("forgotPassword.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        if (email == null || email.trim().isEmpty() ||
            password == null || password.trim().isEmpty()) {
            resp.sendRedirect("forgotPassword.jsp?error=notfound");
            return;
        }

        email = email.trim();

        if (confirmPassword != null && !confirmPassword.equals(password)) {
            resp.sendRedirect("forgotPassword.jsp?error=mismatch");
            return;
        }

        UserDaoImpl userDao = new UserDaoImpl();
        User user = userDao.getUserByEmail(email);

        // Also check if entered identifier might be username
        if (user == null) {
            user = userDao.getUserByUsername(email);
        }

        if (user == null) {
            resp.sendRedirect("forgotPassword.jsp?error=notfound");
            return;
        }

        // Hash the new password with BCrypt
        String hashedPw = BCrypt.hashpw(password, BCrypt.gensalt(12));

        int result = userDao.updatePassword(user.getEmail(), hashedPw);

        if (result > 0) {
            resp.sendRedirect("login.html?passwordReset=true");
        } else {
            resp.sendRedirect("forgotPassword.jsp?error=failed");
        }
    }
}
