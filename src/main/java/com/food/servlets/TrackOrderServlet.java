package com.food.servlets;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.tap.DaoImpl.OrderDaoImpl;
import com.tap.DaoImpl.OrderItemDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.Model.Order;
import com.tap.Model.OrderItem;
import com.tap.Model.Restaurant;
import com.tap.Model.Menu;
import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/trackOrder")
public class TrackOrderServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.html");
            return;
        }

        String orderIdStr = req.getParameter("orderId");
        if (orderIdStr == null || orderIdStr.trim().isEmpty()) {
            resp.sendRedirect("myOrders");
            return;
        }

        try {
            int orderId = Integer.parseInt(orderIdStr);

            OrderDaoImpl orderDao = new OrderDaoImpl();
            Order order = orderDao.getOrder(orderId);

            if (order == null) {
                resp.sendRedirect("myOrders");
                return;
            }

            // Verify that this order belongs to the logged-in user (unless admin)
            User user = (User) session.getAttribute("user");
            if (order.getUserId() != user.getUserId() && !"ADMIN".equals(user.getRole()) && !"SUPER_ADMIN".equals(user.getRole())) {
                resp.sendRedirect("myOrders");
                return;
            }

            RestaurantDaoImpl restaurantDao = new RestaurantDaoImpl();
            Restaurant restaurant = restaurantDao.getRestaurant(order.getRestaurantId());

            OrderItemDaoImpl orderItemDao = new OrderItemDaoImpl();
            List<OrderItem> orderItems = orderItemDao.getOrderItemsByOrderId(orderId);

            MenuDaoImpl menuDao = new MenuDaoImpl();
            Map<Integer, Menu> menuMap = new HashMap<>();

            for (OrderItem item : orderItems) {
                Menu menu = menuDao.getMenu(item.getMenuId());
                if (menu != null) {
                    menuMap.put(item.getMenuId(), menu);
                }
            }

            req.setAttribute("order", order);
            req.setAttribute("restaurant", restaurant);
            req.setAttribute("orderItems", orderItems);
            req.setAttribute("menuMap", menuMap);

            req.getRequestDispatcher("trackOrder.jsp").forward(req, resp);

        } catch (NumberFormatException e) {
            resp.sendRedirect("myOrders");
        }
    }
}
