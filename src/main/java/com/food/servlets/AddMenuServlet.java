package com.food.servlets;

import java.io.IOException;

import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/addMenu")
public class AddMenuServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("addMenu.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Menu menu = new Menu();
        menu.setRestaurantId(Integer.parseInt(req.getParameter("restaurantId")));
        menu.setItemName(req.getParameter("itemName"));
        menu.setDescription(req.getParameter("description"));
        menu.setPrice(Double.parseDouble(req.getParameter("price")));
        menu.setAvailable(Boolean.parseBoolean(req.getParameter("isAvailable")));
        menu.setImagePath(req.getParameter("imagePath"));

        MenuDaoImpl dao = new MenuDaoImpl();
        dao.addMenu(menu);

        resp.sendRedirect("menuList");
    }
}
