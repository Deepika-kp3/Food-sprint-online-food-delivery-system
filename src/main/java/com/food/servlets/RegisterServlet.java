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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");
        String email = req.getParameter("email");
        String address = req.getParameter("address");
        String reqRole = req.getParameter("role");

        String role = (reqRole != null && !reqRole.trim().isEmpty()) ? reqRole.trim() : "CUSTOMER";

        if (confirmPassword != null && !confirmPassword.equals(password)) {
            resp.sendRedirect("register.html?error=mismatch");
            return;
        }

        UserDaoImpl userDaoImpl = new UserDaoImpl();

        if (email != null && userDaoImpl.getUserByEmail(email) != null) {
            resp.sendRedirect("register.html?error=exists");
            return;
        }

        if (name != null && userDaoImpl.getUserByUsername(name) != null) {
            resp.sendRedirect("register.html?error=exists");
            return;
        }

        String hashpw = BCrypt.hashpw(password, BCrypt.gensalt(12));

        User user = new User(name, hashpw, email, address, role);

        int res = userDaoImpl.addUser(user);

        if (res == 1) {
            resp.sendRedirect("login.html?registered=true");
        } else {
            resp.sendRedirect("register.html?error=failed");
        }
    }
}
