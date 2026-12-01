package com.food.servlets;

import java.io.IOException;
import java.util.List;

import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/menuList")
public class MenuListServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        MenuDaoImpl dao = new MenuDaoImpl();

        List<Menu> menus = dao.getAllMenus();

        req.setAttribute("menus", menus);

        req.getRequestDispatcher("adminMenu.jsp").forward(req, resp);
    }
}