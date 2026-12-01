<%@page import="com.tap.Model.Menu"%>

<%
Menu menu = (Menu)request.getAttribute("menu");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Menu</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:
    linear-gradient(rgba(0,0,0,0.65),rgba(0,0,0,0.65)),
    url("https://images.unsplash.com/photo-1504674900247-0877df9cc836");
    background-size:cover;
    background-position:center;
    background-attachment:fixed;
}

.container{
    width:500px;
    margin:50px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,.3);
}

h2{
    text-align:center;
    color:#ff6b35;
    margin-bottom:25px;
}

label{
    font-weight:bold;
    display:block;
    margin-top:15px;
    margin-bottom:5px;
}

input,
textarea,
select{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:8px;
    font-size:15px;
}

input:focus,
textarea:focus,
select:focus{
    outline:none;
    border-color:#ff6b35;
    box-shadow:0 0 8px rgba(255,107,53,.4);
}

.btn{
    width:100%;
    margin-top:25px;
    padding:12px;
    border:none;
    background:#ff6b35;
    color:white;
    font-size:18px;
    border-radius:8px;
    cursor:pointer;
    transition:.3s;
}

.btn:hover{
    background:#ff4500;
}

.back{
    text-align:center;
    margin-top:15px;
}

.back a{
    color:#ff6b35;
    text-decoration:none;
    font-weight:bold;
}

.back a:hover{
    text-decoration:underline;
}

</style>

</head>

<body>

<div class="container">

<h2>🍔 Edit Food Menu</h2>

<form action="editMenu" method="post">

<input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">

<label>Restaurant ID</label>
<input type="number"
name="restaurantId"
value="<%=menu.getRestaurantId()%>">

<label>Item Name</label>
<input type="text"
name="itemName"
value="<%=menu.getItemName()%>">

<label>Description</label>
<textarea rows="3"
name="description"><%=menu.getDescription()%></textarea>

<label>Price (₹)</label>
<input type="number"
step="0.01"
name="price"
value="<%=menu.getPrice()%>">

<label>Availability</label>
<select name="available">
    <option value="true" <%=menu.isAvailable()?"selected":""%>>Available</option>
    <option value="false" <%=!menu.isAvailable()?"selected":""%>>Not Available</option>
</select>

<label>Image Name</label>
<input type="text"
name="imagePath"
value="<%=menu.getImagePath()%>">

<button class="btn" type="submit">
🍕 Update Menu
</button>

</form>

<div class="back">
<a href="adminMenu">← Back to Menu Management</a>
</div>

</div>

</body>
</html>