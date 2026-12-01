package com.food.servlets;

import java.io.IOException;

import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/editRestaurant")
public class EditRestaurantServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req,
                         HttpServletResponse resp)
            throws ServletException, IOException {

        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));

        RestaurantDaoImpl dao = new RestaurantDaoImpl();

        Restaurant restaurant = dao.getRestaurant(restaurantId);

        req.setAttribute("restaurant", restaurant);

        req.getRequestDispatcher("editRestaurant.jsp")
           .forward(req, resp);
    }
}