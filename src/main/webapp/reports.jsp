<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ page import="com.tap.Model.User"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.Model.Order, com.tap.Model.Restaurant"%>
<%@ page import="com.tap.DaoImpl.UserDaoImpl, com.tap.DaoImpl.OrderDaoImpl, com.tap.DaoImpl.RestaurantDaoImpl"%>
<%
User loggedInUser = (User) session.getAttribute("user");
String dashboardLink = "home";
if (loggedInUser != null) {
    if ("SUPER_ADMIN".equals(loggedInUser.getRole())) {
        dashboardLink = "superAdmin.jsp";
    } else if ("ADMIN".equals(loggedInUser.getRole())) {
        dashboardLink = "adminDashboard.jsp";
    }
}

int totalRestaurants = 0;
int totalUsers = 0;
int totalOrders = 0;
double totalRevenue = 0.0;

try {
    List<Restaurant> restList = new RestaurantDaoImpl().getAllRestaurants();
    if (restList != null) totalRestaurants = restList.size();
} catch (Exception e) {}

try {
    List<User> userList = new UserDaoImpl().getAllUsers();
    if (userList != null) totalUsers = userList.size();
} catch (Exception e) {}

try {
    List<Order> orderList = new OrderDaoImpl().getAllOrders();
    if (orderList != null) {
        totalOrders = orderList.size();
        for (Order o : orderList) {
            totalRevenue += o.getTotalAmount();
        }
    }
} catch (Exception e) {}
if(false){
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Food Sprint | Reports</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{

background:
linear-gradient(rgba(0,0,0,.70),rgba(0,0,0,.70)),
url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1800&q=80");

background-size:cover;
background-position:center;
background-attachment:fixed;

overflow-x:hidden;

}

/* Heading */

.header{

text-align:center;
padding:40px;
color:white;

animation:fadeDown 1s;

}

.header h1{

font-size:45px;
color:#ff5722;

}

.header p{

margin-top:10px;
font-size:18px;
color:#ddd;

}

/* Cards */

.container{

width:90%;
max-width:1200px;

margin:auto;

display:grid;

grid-template-columns:repeat(auto-fit,minmax(250px,1fr));

gap:30px;

padding-bottom:50px;

}

.card{

background:rgba(255,255,255,.12);

backdrop-filter:blur(10px);

padding:35px;

border-radius:20px;

text-align:center;

color:white;

transition:.4s;

box-shadow:0 10px 25px rgba(0,0,0,.4);

animation:zoomIn .8s;

}

.card:hover{

transform:translateY(-12px) scale(1.05);

box-shadow:0 20px 35px rgba(255,87,34,.5);

}

.card h2{

font-size:50px;

margin-bottom:10px;

}

.card h3{

margin-bottom:10px;

}

.card p{

color:#ddd;

}

/* Button */

.btn{

display:block;

width:220px;

margin:40px auto;

text-align:center;

text-decoration:none;

background:#ff5722;

padding:15px;

color:white;

font-size:18px;

border-radius:10px;

transition:.3s;

}

.btn:hover{

background:#e64a19;

transform:scale(1.05);

}

/* Animations */

@keyframes zoomIn{

from{

opacity:0;
transform:scale(.5);

}

to{

opacity:1;
transform:scale(1);

}

}

@keyframes fadeDown{

from{

opacity:0;
transform:translateY(-50px);

}

to{

opacity:1;
transform:translateY(0);

}

}

</style>

</head>

<body>

<div class="header">

<h1>📊 Reports Dashboard</h1>

<p>Food Sprint Analytics & Business Overview</p>

</div>

<div class="container">

<div class="card">

<h2>🍽</h2>

<h3>Total Restaurants</h3>

<p><%=totalRestaurants%> Restaurants</p>

</div>

<div class="card">

<h2>👥</h2>

<h3>Total Users</h3>

<p><%=totalUsers%> Registered Users</p>

</div>

<div class="card">

<h2>📦</h2>

<h3>Total Orders</h3>

<p><%=totalOrders%> Orders</p>

</div>

<div class="card">

<h2>💰</h2>

<h3>Total Revenue</h3>

<p>₹<%=String.format("%.2f", totalRevenue)%></p>

</div>

<div class="card">

<h2>🔥</h2>

<h3>Top Restaurant</h3>

<p>Pizza Hut</p>

</div>

<div class="card">

<h2>⭐</h2>

<h3>Top Rated</h3>

<p>4.9 / 5.0</p>

</div>

</div>

<a href="<%=dashboardLink%>" class="btn">
⬅ Back to Dashboard
</a>

</body>
</html>