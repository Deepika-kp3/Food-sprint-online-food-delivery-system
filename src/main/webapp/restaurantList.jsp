<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.User"%>

<%
List<Restaurant> restaurants = (List<Restaurant>)request.getAttribute("restaurants");
User loggedInUser = (User) session.getAttribute("user");
String dashboardLink = "home";
if (loggedInUser != null) {
    if ("SUPER_ADMIN".equals(loggedInUser.getRole())) {
        dashboardLink = "superAdmin.jsp";
    } else if ("ADMIN".equals(loggedInUser.getRole())) {
        dashboardLink = "adminDashboard.jsp";
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Management</title>

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:Segoe UI,Arial,sans-serif;
}

body{
background: linear-gradient(rgba(11, 11, 14, 0.93), rgba(11, 11, 14, 0.93)), url('images/flatlay_food_delivery_bg.jpg') no-repeat center center fixed;
background-size: cover;
color:#ffffff;
padding:30px;
}

h1{
color:#ff6b35;
margin-bottom:20px;
}

.top{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:25px;
}

.btn{

background:#ff6b35;
color:white;
padding:12px 22px;
text-decoration:none;
border-radius:8px;
font-weight:bold;
transition:.3s;

}

.btn:hover{

background:#ff4500;

}

table{
width:100%;
border-collapse:collapse;
background:rgba(22, 22, 28, 0.65);
border: 1px solid rgba(255, 255, 255, 0.08);
box-shadow:0 5px 15px rgba(0,0,0,.3);
color: white;
}

th{
background:#ff4a5a;
color:white;
padding:15px;
}

td{
padding:15px;
text-align:center;
border-bottom:1px solid rgba(255,255,255,0.06);
}

tr:hover{
background:rgba(255, 255, 255, 0.04);
}

img{

width:90px;
height:90px;
object-fit:cover;
border-radius:10px;
border:2px solid #eee;

}

.edit{

background:#2196F3;
color:white;
padding:8px 14px;
text-decoration:none;
border-radius:5px;
margin-right:5px;

}

.delete{

background:#f44336;
color:white;
padding:8px 14px;
text-decoration:none;
border-radius:5px;

}

.edit:hover{

background:#1976D2;

}

.delete:hover{

background:#d32f2f;

}

</style>

</head>

<body>

<div class="top">
  <h1>🍽 Restaurant Management</h1>
  <div>
    <a href="<%=dashboardLink%>" class="btn" style="background:#555; margin-right:10px;">← Back to Dashboard</a>
    <a href="addRestaurant.jsp" class="btn">+ Add Restaurant</a>
  </div>
</div>

<table>

<tr>

<th>Image</th>
<th>ID</th>
<th>Name</th>
<th>Cuisine</th>
<th>Delivery</th>
<th>Rating</th>
<th>Status</th>
<th>Actions</th>

</tr>

<%

if(restaurants!=null){

for(Restaurant r:restaurants){

%>

<tr>

<td>

<img src="<%=request.getContextPath()%>/images/<%=r.getImagePath()%>"
     alt="<%=r.getName()%>">

</td>

<td><%=r.getRestaurantId()%></td>

<td><%=r.getName()%></td>

<td><%=r.getCuisineType()%></td>

<td><%=r.getDeliveryTime()%> mins</td>

<td>⭐ <%=r.getRating()%></td>

<td>

<%=r.isActive()?"✅ Active":"❌ Inactive"%>

</td>

<td>

<a class="edit"
href="editRestaurant?restaurantId=<%=r.getRestaurantId()%>">

Edit

</a>

<a class="delete"
href="deleteRestaurant?restaurantId=<%=r.getRestaurantId()%>"
onclick="return confirm('Are you sure you want to delete this restaurant?')">

Delete

</a>

</td>

</tr>

<%

}

}

%>

</table>

</body>
</html>