package com.food.servlets;

import java.io.IOException;

import com.tap.DaoImpl.OrderDaoImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        int orderId = Integer.parseInt(req.getParameter("orderId"));

        String status = req.getParameter("status");

        OrderDaoImpl dao = new OrderDaoImpl();

        dao.updateOrderStatus(orderId, status);

        resp.sendRedirect("viewOrders");
    }
}