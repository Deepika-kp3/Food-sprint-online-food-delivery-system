<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List, java.util.Map"%>
<%@ page import="com.tap.Model.Menu"%>
<%@ page import="com.tap.Model.Restaurant"%>

<%
Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
List<Menu> allMenusByRestaurant =
        (List<Menu>) request.getAttribute("allMenusByRestaurant");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>
<%=restaurant.getName()%> Menu
</title>

<style>

:root {
  --primary: #e23744;
  --primary-dark: #c62839;
  --accent: #ff9800;
  --accent-2: #ffd54f;
  --success: #16a34a;
  --dark-bg: #120e0e;
  --card-bg: rgba(255, 255, 255, 0.05);
  --card-border: rgba(255, 255, 255, 0.1);
}

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',sans-serif;
}

body{
  background: 
    radial-gradient(circle at 15% 20%, rgba(226, 55, 68, 0.15), transparent 40%),
    radial-gradient(circle at 85% 15%, rgba(255, 152, 0, 0.12), transparent 38%),
    radial-gradient(circle at 50% 90%, rgba(226, 55, 68, 0.1), transparent 45%),
     #000;
  color: #fff;
  min-height: 100vh;
  position: relative;
  overflow-x: hidden;
}

body::before {
  content: '';
  position: absolute;
  inset: 0;
  background-image: radial-gradient(circle, rgba(255,255,255,.03) 1px, transparent 1px);
  background-size: 24px 24px;
  pointer-events: none;
  z-index: 0;
}

header{
  background: rgba(0,0,0,.92);
  backdrop-filter: blur(12px);
  -webkit-backdrop-filter: blur(12px);
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  color: white;
  padding: 30px;
  text-align: center;
  font-size: 35px;
  font-weight: bold;
  position: relative;
  z-index: 10;
  box-shadow: 0 4px 30px rgba(0, 0, 0, 0.5);
  display: flex;
  justify-content: center;
  align-items: center;
  gap: 12px;
}

.back-btn {
  position: absolute;
  left: 30px;
  top: 50%;
  transform: translateY(-50%);
  background: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.2);
  color: #fff;
  padding: 8px 18px;
  border-radius: 25px;
  text-decoration: none;
  font-size: 14px;
  font-weight: bold;
  display: flex;
  align-items: center;
  gap: 6px;
  transition: all 0.3s ease;
}

.back-btn:hover {
  background: var(--primary);
  border-color: var(--primary);
  box-shadow: 0 0 15px rgba(226, 55, 68, 0.4);
}

.subheading{
  text-align: center;
  padding: 25px 20px;
  font-size: 18px;
  color: #cfcfcf;
  position: relative;
  z-index: 10;
}

.container{
  width: 90%;
  max-width: 1200px;
  margin: auto;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
  gap: 30px;
  padding-bottom: 60px;
  position: relative;
  z-index: 10;
}

.card{
  background: rgba(18,18,18,.95);
  backdrop-filter: blur(8px);
  -webkit-backdrop-filter: blur(8px);
  border: 1px solid var(--card-border);
  border-radius: 18px;
  overflow: hidden;
  box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
  transition: transform 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275), box-shadow 0.4s ease;
  display: flex;
  flex-direction: column;
}

.card:hover{
  transform: translateY(-10px) scale(1.02);
  box-shadow: 0 15px 35px rgba(226, 55, 68, 0.25);
  border-color: rgba(226, 55, 68, 0.4);
}

.card img{
  width: 100%;
  height: 220px;
  object-fit: cover;
  display: block;
  transition: transform 0.5s ease;
}

.card:hover img{
  transform: scale(1.05);
}

.content{
  padding: 22px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
}

.content h2{
  margin-bottom: 12px;
  color: #fff;
  font-size: 22px;
}

.content p{
  color: #b0b0b0;
  line-height: 24px;
  font-size: 14px;
  flex-grow: 1;
  margin-bottom: 15px;
}

.price{
  font-size: 26px;
  font-weight: bold;
  color: var(--accent-2);
  margin-top: auto;
  text-shadow: 0 2px 10px rgba(255, 213, 79, 0.2);
}

.available{
  margin: 10px 0;
  font-weight: bold;
  font-size: 14px;
  display: inline-flex;
  align-items: center;
  gap: 6px;
}

.available.in-stock{
  color: #4ade80;
}

.available.out-of-stock{
  color: #f87171;
}

button{
  margin-top: 15px;
  width: 100%;
  padding: 12px;
  border: none;
  background: linear-gradient(135deg, var(--primary), var(--primary-dark));
  color: white;
  font-size: 16px;
  font-weight: bold;
  border-radius: 30px;
  cursor: pointer;
  box-shadow: 0 4px 15px rgba(226, 55, 68, 0.3);
  transition: all 0.3s ease;
}

button:hover{
  background: linear-gradient(135deg, var(--primary-dark), #a31d2b);
  box-shadow: 0 6px 20px rgba(226, 55, 68, 0.5);
  transform: translateY(-2px);
}

button:active {
  transform: translateY(0);
}

/* Floating emojis */
.floating-food {
  position: absolute;
  pointer-events: none;
  font-size: 30px;
  opacity: 0;
  z-index: 1;
  animation: floatUpSlow 22s infinite linear;
}

@keyframes floatUpSlow {
  0% {
    transform: translateY(100vh) rotate(0deg);
    opacity: 0;
  }
  10% {
    opacity: 0.22;
  }
  90% {
    opacity: 0.22;
  }
  100% {
    transform: translateY(-100px) rotate(360deg);
    opacity: 0;
  }
}

footer{
  background:#000;
  color: #888;
  text-align: center;
  padding: 25px;
  margin-top: 60px;
  border-top: 1px solid rgba(255, 255, 255, 0.05);
  position: relative;
  z-index: 10;
}

</style>

</head>

<body>

<div class="floating-food" style="left:5%; animation-duration: 20s; animation-delay: 0s;">🍕</div>
<div class="floating-food" style="left:20%; animation-duration: 25s; animation-delay: 5s;">🍔</div>
<div class="floating-food" style="left:35%; animation-duration: 18s; animation-delay: 2s;">🍟</div>
<div class="floating-food" style="left:50%; animation-duration: 22s; animation-delay: 7s;">🍣</div>
<div class="floating-food" style="left:65%; animation-duration: 27s; animation-delay: 4s;">🍜</div>
<div class="floating-food" style="left:80%; animation-duration: 21s; animation-delay: 1s;">🥗</div>
<div class="floating-food" style="left:92%; animation-duration: 24s; animation-delay: 6s;">🍰</div>

<header>

<a href="home" class="back-btn">← Back</a>

🍔 <%=restaurant.getName()%> Menu

</header>

<div class="subheading">

Choose your favourite food and enjoy delicious meals.

</div>

<div class="container">

<%

if(allMenusByRestaurant!=null){

for(Menu menu:allMenusByRestaurant){

%>

<div class="card">

<img src="<%=request.getContextPath()%>/images/<%=menu.getImagePath()%>"
     alt="<%=menu.getItemName()%>"
     onerror="this.src='<%=request.getContextPath()%>/images/no-image.png';">

<div class="content">

<h2>

<%=menu.getItemName()%>

</h2>

<p>

<%=menu.getDescription()%>

</p>

<div class="price">

₹ <%=menu.getPrice()%>

</div>

<p class="<%=menu.isAvailable()?"available in-stock":"available out-of-stock"%>">

<%=menu.isAvailable()?"✔ Available":"❌ Out Of Stock"%>

</p>

<%
boolean isWishlisted = false;
if (session.getAttribute("wishlist") != null) {
    java.util.Map<Integer, Menu> sWishlist = (java.util.Map<Integer, Menu>) session.getAttribute("wishlist");
    isWishlisted = sWishlist.containsKey(menu.getMenuId());
}
%>
<div class="menu-action-buttons" style="display: flex; gap: 10px; margin-top: 15px; width: 100%;">
    <!-- Add To Cart Form -->
    <form action="callCartServlet" method="post" style="flex: 1.5; display: flex;">
        <input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
        <input type="hidden" name="restaurantId" value="<%=menu.getRestaurantId()%>">
        <input type="hidden" name="quantity" value="1">
        <input type="hidden" name="action" value="add">
        <button type="submit" style="margin-top: 0; padding: 12px; border-radius: 25px; width: 100%;">🛒 Add to Cart</button>
    </form>
    
    <!-- Add to Wishlist Form -->
    <form action="wishlist" method="post" style="flex: 1; display: flex;">
        <input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
        <input type="hidden" name="restaurantId" value="<%=menu.getRestaurantId()%>">
        <input type="hidden" name="action" value="<%=isWishlisted ? "remove" : "add"%>">
        <button type="submit" style="margin-top: 0; padding: 12px; border-radius: 25px; background: <%=isWishlisted ? "rgba(226, 55, 68, 0.2)" : "rgba(255, 255, 255, 0.08)"%>; border: 1.5px solid <%=isWishlisted ? "var(--primary)" : "rgba(255, 255, 255, 0.15)"%>; color: <%=isWishlisted ? "var(--primary)" : "white"%>; width: 100%; font-size: 14px; box-shadow: none; font-weight: bold; transition: all 0.25s ease;"><%=isWishlisted ? "♥ Saved" : "♡ Save"%></button>
    </form>
</div>

</div>

</div>

<%

}

}

%>

</div>

<footer>

🍽 Food Sprint | Fresh Food • Fast Delivery • Happy Customers

</footer>

</body>

</html>