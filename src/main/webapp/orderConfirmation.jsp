<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Successful</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
display:flex;
justify-content:center;
align-items:center;
height:100vh;
background:
linear-gradient(rgba(0,0,0,.75),rgba(0,0,0,.75)),
url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1800&q=80");
background-size:cover;
background-position:center;
}

.container{
background:rgba(255,255,255,.12);
backdrop-filter:blur(12px);
padding:40px;
border-radius:15px;
text-align:center;
color:white;
width:450px;
}

h1{
color:#4CAF50;
margin-bottom:20px;
}

p{
font-size:18px;
margin-bottom:25px;
}

a{
display:inline-block;
padding:12px 25px;
background:#ff5722;
color:white;
text-decoration:none;
border-radius:8px;
margin:10px;
}

a:hover{
background:#e64a19;
}

</style>

</head>
<body>

<%
String orderIdParam = request.getParameter("orderId");
com.tap.Model.Order confirmedOrder = null;
if (orderIdParam != null && !orderIdParam.trim().isEmpty()) {
    try {
        confirmedOrder = new com.tap.DaoImpl.OrderDaoImpl().getOrder(Integer.parseInt(orderIdParam));
    } catch(Exception e) {}
}
%>

<div class="container">

<h1>🎉 Order Placed Successfully!</h1>

<p>Your order has been placed successfully.</p>

<% if (orderIdParam != null && !orderIdParam.trim().isEmpty()) { %>
<div style="background: rgba(255,255,255,0.08); padding: 15px; border-radius: 10px; margin-bottom: 20px; border: 1px solid rgba(255,255,255,0.1);">
    <p style="font-size: 16px; color: #ffd54f; margin-bottom: 8px; font-weight: bold;">Order ID: #<%=orderIdParam%></p>
<% if (confirmedOrder != null) { %>
    <p style="font-size: 14px; color: #a7f3d0; margin-bottom: 8px;">💳 Payment: <b><%=confirmedOrder.getPaymentMethod()%></b> (<span style="color:#6ee7b7;"><%=confirmedOrder.getStatus()%></span>)</p>
<% } %>
    <p style="font-size: 14px; color: #ddd; margin-bottom: 12px;">🕒 Estimated Delivery Time: 30-40 mins</p>
    <a href="trackOrder?orderId=<%=orderIdParam%>" style="background:#4CAF50; margin: 0; padding: 10px 20px; font-weight: bold; font-size: 15px;">Track My Order 📍</a>
</div>
<% } %>

<a href="myOrders">View My Orders</a>

<a href="home">Continue Shopping</a>

</div>

</body>
</html>