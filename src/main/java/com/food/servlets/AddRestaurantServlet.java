package com.food.servlets;

import java.io.IOException;

import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.Model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/addRestaurant")
public class AddRestaurantServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req,
            HttpServletResponse resp)
            throws ServletException, IOException {

        Restaurant restaurant = new Restaurant();

        restaurant.setName(req.getParameter("name"));
        restaurant.setCuisineType(req.getParameter("cuisineType"));
        restaurant.setDeliveryTime(
                Integer.parseInt(req.getParameter("deliveryTime")));
        restaurant.setAddress(req.getParameter("address"));
        restaurant.setRating(
                Double.parseDouble(req.getParameter("rating")));
        restaurant.setActive(
                Boolean.parseBoolean(req.getParameter("active")));
        restaurant.setImagePath(req.getParameter("imagePath"));

        RestaurantDaoImpl dao = new RestaurantDaoImpl();

        dao.addRestaurant(restaurant);

        resp.sendRedirect("restaurantList");
    }
}