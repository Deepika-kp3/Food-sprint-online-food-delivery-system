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
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String password = req.getParameter("password");

        System.out.println("Entered Username/Email = " + name);

        UserDaoImpl userDao = new UserDaoImpl();
        User user = userDao.getUserByUsername(name);

        // Also check by email if username doesn't match
        if (user == null && name != null && name.contains("@")) {
            user = userDao.getUserByEmail(name);
        }

        if (user == null) {
            System.out.println("USER NOT FOUND");
            resp.sendRedirect("login.html?error=invalid");
            return;
        }

        boolean match = false;
        try {
            match = BCrypt.checkpw(password, user.getPassword());
        } catch (Exception e) {
            // In case existing password was stored as plain text
            match = password.equals(user.getPassword());
        }

        System.out.println("Password Match = " + match);

        if (match) {
            System.out.println("LOGIN SUCCESS");

            HttpSession session = req.getSession();

            session.setAttribute("user", user);
            session.setAttribute("name", user.getName());
            session.setAttribute("role", user.getRole());
            session.setAttribute("loginSuccess", true);

            String role = user.getRole();
            if ("SUPER_ADMIN".equalsIgnoreCase(role)) {
                resp.sendRedirect("superAdmin.jsp");
            } else if ("ADMIN".equalsIgnoreCase(role)) {
                resp.sendRedirect("adminDashboard.jsp");
            } else {
                resp.sendRedirect("home");
            }
        } else {
            System.out.println("WRONG PASSWORD");
            resp.sendRedirect("login.html?error=invalid");
        }
    }
}
