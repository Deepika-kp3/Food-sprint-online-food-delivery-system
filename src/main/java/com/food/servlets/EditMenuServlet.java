package com.food.servlets;

import java.io.IOException;

import com.tap.Dao.MenuDao;
import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/editMenu")
public class EditMenuServlet extends HttpServlet {

    MenuDao menuDAO = new MenuDaoImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        Menu menu = menuDAO.getMenu(menuId);

        req.setAttribute("menu", menu);

        req.getRequestDispatcher("editMenu.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        Menu menu = new Menu();

        menu.setMenuId(Integer.parseInt(req.getParameter("menuId")));
        menu.setRestaurantId(Integer.parseInt(req.getParameter("restaurantId")));
        menu.setItemName(req.getParameter("itemName"));
        menu.setDescription(req.getParameter("description"));
        menu.setPrice(Float.parseFloat(req.getParameter("price")));
        menu.setAvailable(Boolean.parseBoolean(req.getParameter("available")));
        menu.setImagePath(req.getParameter("imagePath"));

        menuDAO.updateMenu(menu);

        resp.sendRedirect("adminMenu");
    }
}