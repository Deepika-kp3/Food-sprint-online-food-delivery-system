package com.food.servlets;

import java.io.IOException;
import com.tap.DaoImpl.UserDaoImpl;
import com.tap.Model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.html");
            return;
        }

        User sessionUser = (User) session.getAttribute("user");
        int userId = Integer.parseInt(req.getParameter("userId"));
        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String address = req.getParameter("address");

        User user = new User();
        user.setUserId(userId);
        user.setName(name);
        user.setEmail(email);
        user.setAddress(address);
        user.setRole(sessionUser.getRole()); // retain current role

        UserDaoImpl dao = new UserDaoImpl();
        int result = dao.updateUser(user);

        if (result > 0) {
            // Update current user in session
            sessionUser.setName(name);
            sessionUser.setEmail(email);
            sessionUser.setAddress(address);
            session.setAttribute("user", sessionUser);
            session.setAttribute("name", name);
        }

        resp.sendRedirect("home");
    }
}
