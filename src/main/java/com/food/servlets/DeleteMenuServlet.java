package com.food.servlets;

import java.io.IOException;

import com.tap.Dao.MenuDao;
import com.tap.DaoImpl.MenuDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/deleteMenu")
public class DeleteMenuServlet extends HttpServlet {

    MenuDao menuDAO = new MenuDaoImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int menuId = Integer.parseInt(req.getParameter("menuId"));

        menuDAO.deleteMenu(menuId);   // Correct variable name

        resp.sendRedirect("adminMenu");
    }
}