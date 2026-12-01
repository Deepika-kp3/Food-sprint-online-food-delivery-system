package com.food.servlets;

import java.io.IOException;

import com.tap.DaoImpl.MenuDaoImpl;
import com.tap.Model.Cart;
import com.tap.Model.CartItem;
import com.tap.Model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/callCartServlet")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        System.out.println("====================================");
        System.out.println("******** CART SERVLET HIT ********");

        HttpSession session = req.getSession();

        String action = req.getParameter("action");
        String menuIdStr = req.getParameter("menuId");
        String qtyStr = req.getParameter("quantity");
        String restaurantStr = req.getParameter("restaurantId");
        String ajax = req.getParameter("ajax");

        System.out.println("Action       : " + action);
        System.out.println("Menu Id      : " + menuIdStr);
        System.out.println("Quantity     : " + qtyStr);
        System.out.println("RestaurantId : " + restaurantStr);
        System.out.println("Ajax         : " + ajax);

        Cart cart = (Cart) session.getAttribute("cart");

        if (cart == null) {
            cart = new Cart();
            session.setAttribute("cart", cart);
            System.out.println("New Cart Created");
        }

        Integer oldRestaurantId =
                (Integer) session.getAttribute("restaurantId");

        Integer newRestaurantId = null;

        if (restaurantStr != null && !restaurantStr.isBlank()) {
            newRestaurantId = Integer.parseInt(restaurantStr);
        }

        if ("add".equals(action)) {

            if (oldRestaurantId != null &&
                    !oldRestaurantId.equals(newRestaurantId) &&
                    !cart.getItems().isEmpty()) {

                System.out.println("Different Restaurant -> Clearing Cart");

                cart = new Cart();
                session.setAttribute("cart", cart);
            }

            session.setAttribute("restaurantId", newRestaurantId);

            addItemToCart(menuIdStr, qtyStr, cart);
        }

        else if ("update".equals(action)) {

            int menuId = Integer.parseInt(menuIdStr);
            int qty = Integer.parseInt(qtyStr);

            cart.updateItem(menuId, qty);

            System.out.println("Updated Item");
        }

        else if ("remove".equals(action) ||
                 "delete".equals(action)) {

            int menuId = Integer.parseInt(menuIdStr);

            cart.removeItem(menuId);

            System.out.println("Removed Item");
        }

        else if ("clear".equals(action)) {

            cart.getItems().clear();

            System.out.println("Cart Cleared");
        }

        int totalItems = 0;

        for (CartItem item : cart.getItems().values()) {

            totalItems += item.getQuantity();

            System.out.println(item.getName()
                    + " Qty = "
                    + item.getQuantity());
        }

        System.out.println("Total Items = " + totalItems);
        System.out.println("Cart Size   = " + cart.getItems().size());

        if ("true".equals(ajax)) {

            resp.setContentType("application/json");

            resp.getWriter().write(
                    "{\"status\":\"success\",\"totalItems\":"
                            + totalItems + "}"
            );

            return;
        }

        resp.sendRedirect("cart.jsp");
    }

    private void addItemToCart(String menuIdStr,
                               String qtyStr,
                               Cart cart) {

        try {

            int menuId = Integer.parseInt(menuIdStr);

            int quantity = 1;

            if (qtyStr != null && !qtyStr.isBlank()) {
                quantity = Integer.parseInt(qtyStr);
            }

            System.out.println("Searching Menu...");

            MenuDaoImpl dao = new MenuDaoImpl();

            Menu menu = dao.getMenu(menuId);

            System.out.println("Menu Object = " + menu);

            if (menu == null) {

                System.out.println("MENU NOT FOUND");

                return;
            }

            CartItem item = new CartItem(
                    menu.getMenuId(),
                    menu.getRestaurantId(),
                    menu.getItemName(),
                    menu.getPrice(),
                    quantity
            );

            System.out.println("Before Add = "
                    + cart.getItems().size());

            cart.addItem(item);

            System.out.println("After Add = "
                    + cart.getItems().size());

        }
        catch (Exception e) {

            e.printStackTrace();
        }
    }
}