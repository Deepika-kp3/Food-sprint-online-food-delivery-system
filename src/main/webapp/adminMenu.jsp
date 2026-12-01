<%@page import="java.util.List"%>
<%@page import="com.tap.Model.Menu"%>

<%
List<Menu> menus=(List<Menu>)request.getAttribute("menus");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Manage Menu</title>

<style>

body{

font-family:Segoe UI;

background:#f4f6f9;

margin:0;

padding:30px;

}

h1{

color:#ff6b35;

}

table{

width:100%;

border-collapse:collapse;

background:white;

margin-top:20px;

}

th{

background:#ff6b35;

color:white;

padding:15px;

}

td{

padding:15px;

border-bottom:1px solid #ddd;

text-align:center;

}

img{

width:80px;

height:80px;

object-fit:cover;

border-radius:8px;

}

.btn{

padding:8px 15px;

background:#ff6b35;

color:white;

text-decoration:none;

border-radius:5px;

margin:2px;

}

.btn:hover{

background:#ff4500;

}

.top{

display:flex;

justify-content:space-between;

align-items:center;

}

</style>

</head>

<body>

<div class="top">

<h1>🍕 Menu Management</h1>

<a class="btn" href="addMenu.jsp">+ Add Menu</a>

</div>

<table>

<tr>

<th>Image</th>

<th>ID</th>

<th>Restaurant ID</th>

<th>Item Name</th>

<th>Description</th>

<th>Price</th>

<th>Available</th>

<th>Actions</th>

</tr>

<%

for(Menu m:menus){

%>

<tr>
<td>
    <img src="<%=request.getContextPath()%>/images/<%=m.getImagePath()%>"
         alt="Food Image"
         width="80"
         height="80">
</td>

<td><%=m.getMenuId()%></td>

<td><%=m.getRestaurantId()%></td>

<td><%=m.getItemName()%></td>

<td><%=m.getDescription()%></td>

<td>&#8377; <%=m.getPrice()%></td>

<td>

<%=m.isAvailable()?"Yes":"No"%>

</td>

<td>

<a class="btn" href="editMenu?menuId=<%=m.getMenuId()%>">Edit</a>

<a class="btn" href="deleteMenu?menuId=<%=m.getMenuId()%>">Delete</a>

</td>

</tr>

<%

}

%>

</table>

</body>

</html>