package com.tap.Dao;

import java.util.List;
import com.tap.Model.Order;

public interface OrderDao {

    int addOrder(Order order);

    void updateOrder(Order order);

    void deleteOrder(int orderId);

    Order getOrder(int orderId);

    List<Order> getAllOrders();

    List<Order> getOrdersByUserId(int userId);

    void updateOrderStatus(int orderId, String status);
}