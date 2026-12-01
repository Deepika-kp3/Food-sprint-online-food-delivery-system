package com.food.servlets;

import java.io.IOException;
import java.util.LinkedHashMap;
import java.util.Map;

import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.DaoImpl.RestaurantDaoImpl;
import com.tap.Model.Menu;
import com.tap.Model.Restaurant;
import com.tap.Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/wishlist")
public class WishlistServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        String ajax = req.getParameter("ajax");

        System.out.println("WishlistServlet called. Session User: " + (user != null ? user.getName() : "NULL") + ", ajax: " + ajax);

        // If AJAX request and user is not logged in, return JSON response instead of HTML redirect
        if (user == null) {
            if ("true".equals(ajax)) {
                resp.setContentType("application/json");
                resp.setCharacterEncoding("UTF-8");
                resp.getWriter().write("{\"status\":\"login_required\", \"message\":\"Please login to save items to your wishlist.\", \"redirect\":\"login.html\"}");
                return;
            } else {
                resp.sendRedirect("login.html");
                return;
            }
        }

        String type = req.getParameter("type");
        String action = req.getParameter("action");

        if ("restaurant".equals(type)) {
            @SuppressWarnings("unchecked")
            Map<Integer, Restaurant> favRestaurants = (Map<Integer, Restaurant>) session.getAttribute("favRestaurants");
            if (favRestaurants == null) {
                favRestaurants = new LinkedHashMap<>();
                session.setAttribute("favRestaurants", favRestaurants);
            }
            String restIdParam = req.getParameter("restaurantId");
            if (restIdParam != null && action != null) {
                try {
                    int restId = Integer.parseInt(restIdParam.trim());
                    if ("add".equals(action)) {
                        RestaurantDaoImpl restDao = new RestaurantDaoImpl();
                        Restaurant r = restDao.getRestaurant(restId);
                        if (r != null) {
                            favRestaurants.put(restId, r);
                        }
                    } else if ("remove".equals(action)) {
                        favRestaurants.remove(restId);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                session.setAttribute("favRestaurants", favRestaurants);
            }

            if ("true".equals(ajax)) {
                resp.setContentType("application/json");
                resp.setCharacterEncoding("UTF-8");
                boolean isFav = false;
                try {
                    if (restIdParam != null) {
                        int restId = Integer.parseInt(restIdParam.trim());
                        isFav = favRestaurants.containsKey(restId);
                    }
                } catch (Exception e) {}
                resp.getWriter().write("{\"status\":\"success\", \"isWishlisted\":" + isFav + "}");
                return;
            }
            resp.sendRedirect("home");
            return;
        }

        @SuppressWarnings("unchecked")
        Map<Integer, Menu> wishlist = (Map<Integer, Menu>) session.getAttribute("wishlist");
        if (wishlist == null) {
            wishlist = new LinkedHashMap<>();
            session.setAttribute("wishlist", wishlist);
        }
        String menuIdParam = req.getParameter("menuId");

        if (action != null && menuIdParam != null) {
            try {
                int menuId = Integer.parseInt(menuIdParam.trim());

                if ("add".equals(action)) {
                    MenuDaoImpl menuDao = new MenuDaoImpl();
                    Menu menu = menuDao.getMenu(menuId);
                    if (menu != null) {
                        wishlist.put(menuId, menu);
                    }
                } else if ("remove".equals(action)) {
                    wishlist.remove(menuId);
                }

            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
            session.setAttribute("wishlist", wishlist);
        }

        if ("true".equals(ajax)) {
            resp.setContentType("application/json");
            resp.setCharacterEncoding("UTF-8");
            boolean isWishlisted = false;
            if (menuIdParam != null) {
                try {
                    int menuId = Integer.parseInt(menuIdParam.trim());
                    isWishlisted = wishlist.containsKey(menuId);
                } catch (Exception e) {}
            }
            resp.getWriter().write("{\"status\":\"success\", \"action\":\"" + action + "\", \"isWishlisted\":" + isWishlisted + "}");
            return;
        }

        String restaurantId = req.getParameter("restaurantId");
        if (restaurantId != null && !restaurantId.trim().isEmpty()) {
            resp.sendRedirect("menu?restaurantId=" + restaurantId);
        } else {
            if (action != null) {
                resp.sendRedirect("wishlist");
            } else {
                req.getRequestDispatcher("wishlist.jsp").forward(req, resp);
            }
        }
    }
}
