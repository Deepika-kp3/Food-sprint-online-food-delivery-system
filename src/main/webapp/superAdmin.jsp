<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.Model.User"%>
<%@ page import="com.tap.Model.Order"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.DaoImpl.UserDaoImpl"%>
<%@ page import="com.tap.DaoImpl.OrderDaoImpl"%>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl"%>
<%
String role=(String)session.getAttribute("role");
if(role==null || (!role.equals("SUPER_ADMIN") && !role.equals("ADMIN"))){
 response.sendRedirect("login.html");
 return;
}
String adminName=(String)session.getAttribute("name");
if(adminName==null) adminName="Admin";

// Fetch Live Database Stats
RestaurantDaoImpl restaurantDao = new RestaurantDaoImpl();
OrderDaoImpl orderDao = new OrderDaoImpl();
UserDaoImpl userDao = new UserDaoImpl();

int totalRestaurants = 0;
try {
    List<Restaurant> restList = restaurantDao.getAllRestaurants();
    if (restList != null) totalRestaurants = restList.size();
} catch (Exception e) {}

int totalUsers = 0;
try {
    List<User> userList = userDao.getAllUsers();
    if (userList != null) totalUsers = userList.size();
} catch (Exception e) {}

int totalOrders = 0;
double totalRevenue = 0.0;
List<Order> allOrders = null;
try {
    allOrders = orderDao.getAllOrders();
    if (allOrders != null) {
        totalOrders = allOrders.size();
        for (Order o : allOrders) {
            totalRevenue += o.getTotalAmount();
        }
    }
} catch (Exception e) {}
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Sprint | Super Admin</title>
<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:Segoe UI,Arial,sans-serif}
body{background:#f4f6f9}
.sidebar{position:fixed;left:0;top:0;width:240px;height:100vh;background:#1f2937;color:#fff;padding:25px 0}
.logo{text-align:center;font-size:28px;font-weight:bold;color:#ff6b35;margin-bottom:30px}
.sidebar ul{list-style:none}.sidebar a{display:block;padding:16px 28px;color:#fff;text-decoration:none}
.sidebar a:hover,.active a{background:#ff6b35}
.main{margin-left:240px;padding:25px}
.topbar{display:flex;justify-content:space-between;background:#fff;padding:20px;border-radius:10px;box-shadow:0 2px 8px rgba(0,0,0,.1)}
.cards{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px;margin-top:25px}
.card,.box{background:#fff;padding:25px;border-radius:12px;box-shadow:0 2px 8px rgba(0,0,0,.08)}
.card h2{color:#ff6b35;font-size:34px;margin:8px 0;}
.card p{color:#64748b;font-size:13px;}
.buttons a{display:inline-block;margin:10px 10px 0 0;padding:12px 18px;background:#ff6b35;color:#fff;text-decoration:none;border-radius:8px;font-weight:500;}
.buttons a:hover{background:#e65a28;}
table{width:100%;border-collapse:collapse;margin-top:15px}
th,td{padding:12px;border-bottom:1px solid #ddd;text-align:left;}
th{background:#ff6b35;color:#fff}
.footer{text-align:center;padding:20px;color:#666}
</style>
</head>
<body>
<div class="sidebar">
<div class="logo">🍔 Food Sprint</div>
<ul>
<li class="active"><a href="superAdmin.jsp">🏠 Dashboard</a></li>
<li><a href="restaurantList">🍽 Restaurants</a></li>
<li><a href="menuList">🍕 Menus</a></li>
<li><a href="viewUsers">👥 Users</a></li>
<li><a href="viewOrders">📦 Orders</a></li>
<li><a href="reports.jsp">📊 Reports</a></li>
<li><a href="home">🏠 Customer View</a></li>
<li><a href="logout">🚪 Logout</a></li>
</ul>
</div>
<div class="main">
<div class="topbar">
<h2>Super Admin Dashboard</h2>
<div>Welcome <b><%=adminName%></b> (<%=role%>)</div>
</div>
<div class="cards">
<div class="card"><h3>Restaurants</h3><h2><%=totalRestaurants%></h2><p>Total Registered Restaurants</p></div>
<div class="card"><h3>Users</h3><h2><%=totalUsers%></h2><p>Total Registered Users</p></div>
<div class="card"><h3>Orders</h3><h2><%=totalOrders%></h2><p>Total Processed Orders</p></div>
<div class="card"><h3>Revenue</h3><h2>₹<%=String.format("%.2f", totalRevenue)%></h2><p>Total Gross Volume</p></div>
</div>
<div class="box">
<h2>Quick Actions</h2>
<div class="buttons">
<a href="addRestaurant.jsp">+ Add Restaurant</a>
<a href="addMenu.jsp">+ Add Menu Item</a>
<a href="menuList">Manage Menu</a>
<a href="viewUsers">Manage Users</a>
<a href="viewOrders">View Orders</a>
<a href="reports.jsp">Analytics Reports</a>
</div>
</div>
<div class="box">
<h2>🍽 Registered Restaurants</h2>
<table>
<tr><th>ID</th><th>Restaurant Name</th><th>Cuisine Type</th><th>Delivery Time</th><th>Rating</th><th>Actions</th></tr>
<%
if (restList != null && !restList.isEmpty()) {
    int maxDisplay = Math.min(restList.size(), 6);
    for (int i = 0; i < maxDisplay; i++) {
        Restaurant r = restList.get(i);
%>
<tr>
    <td><b>#<%=r.getRestaurantId()%></b></td>
    <td><b><%=r.getName()%></b></td>
    <td><%=r.getCuisineType()%></td>
    <td><%=r.getDeliveryTime()%> mins</td>
    <td>⭐ <%=r.getRating()%></td>
    <td>
        <a href="menuList" style="color:#ff6b35;text-decoration:none;font-weight:600;margin-right:8px;">Menus</a>
        <a href="editRestaurant?restaurantId=<%=r.getRestaurantId()%>" style="color:#2196F3;text-decoration:none;font-weight:600;">Edit</a>
    </td>
</tr>
<%
    }
} else {
%>
<tr><td colspan="6" style="text-align:center;padding:20px;color:#888;">No restaurants registered yet.</td></tr>
<%
}
%>
</table>
</div>
<div class="footer">© 2026 Food Sprint</div>
</div>
</body>
</html>
