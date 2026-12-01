<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.Menu"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.Cart"%>
<%@ page import="com.tap.Model.CartItem"%>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl"%>
<%@ page import="java.util.Map"%>
<%@ page import="com.tap.Model.User"%>

<%
User loggedInUser = (User) session.getAttribute("user");
if (loggedInUser == null) {
    response.sendRedirect("login.html");
    return;
}
@SuppressWarnings("unchecked")
Map<Integer, Menu> wishlist = (Map<Integer, Menu>) session.getAttribute("wishlist");

@SuppressWarnings("unchecked")
Map<Integer, Restaurant> favRestaurants = (Map<Integer, Restaurant>) session.getAttribute("favRestaurants");

RestaurantDaoImpl restaurantDao = new RestaurantDaoImpl();

Cart cart = (Cart) session.getAttribute("cart");
int cartSizeCount = 0;
if (cart != null && cart.getItems() != null) {
    for (CartItem ci : cart.getItems().values()) {
        cartSizeCount += ci.getQuantity();
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Food Sprint | My Wishlist</title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

<style>
:root {
  --primary: #ff4a5a;
  --primary-dark: #e03544;
  --accent: #ff9800;
  --accent-2: #ffd54f;
  --success: #10b981;
  --bg-light: #0b0b0e;
  --card-bg: rgba(22, 22, 28, 0.65);
  --text-main: #ffffff;
  --text-muted: #8b8b9c;
  --border-light: rgba(255, 255, 255, 0.08);
  --shadow-sm: 0 2px 8px rgba(0,0,0,0.3);
  --shadow-md: 0 8px 24px rgba(0,0,0,0.4);
  --shadow-lg: 0 16px 36px rgba(0,0,0,0.6);
}

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Poppins', sans-serif;
}

body {
  background: linear-gradient(rgba(11, 11, 14, 0.93), rgba(11, 11, 14, 0.93)), url('images/flatlay_food_delivery_bg.jpg') no-repeat center center fixed;
  background-size: cover;
  color: var(--text-main);
  min-height: 100vh;
}

.food-bg-floating {
  position: fixed;
  inset: 0;
  pointer-events: none;
  z-index: 0;
  opacity: 0.12;
}

.food-bg-floating span {
  position: absolute;
  font-size: 36px;
  animation: floatBG 15s ease-in-out infinite alternate;
}

@keyframes floatBG {
  0% { transform: translateY(0) rotate(0deg); }
  100% { transform: translateY(-40px) rotate(20deg); }
}

/* NAVBAR */
header {
  position: sticky;
  top: 0;
  background: rgba(255, 255, 255, 0.95);
  backdrop-filter: blur(8px);
  -webkit-backdrop-filter: blur(8px);
  border-bottom: 1px solid var(--border-light);
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 16px 60px;
  z-index: 1000;
  box-shadow: var(--shadow-sm);
}

.logo {
  font-size: 26px;
  font-weight: 800;
  color: var(--primary);
  display: flex;
  align-items: center;
  gap: 8px;
  text-decoration: none;
}

nav a {
  color: var(--text-main);
  text-decoration: none;
  margin-left: 24px;
  font-weight: 600;
  font-size: 15px;
  transition: color 0.2s ease;
}

nav a:hover {
  color: var(--primary);
}

.cart-badge {
  position: absolute;
  top: -8px;
  right: -12px;
  background: var(--primary);
  color: white;
  font-size: 10px;
  font-weight: bold;
  padding: 2px 6px;
  border-radius: 50%;
}

.page-title {
  width: 90%;
  max-width: 1200px;
  margin: 40px auto 20px;
  text-align: left;
}

.page-title h1 {
  font-size: 32px;
  font-weight: 800;
  color: var(--text-main);
  display: flex;
  align-items: center;
  gap: 10px;
}

.section-subheading {
  width: 90%;
  max-width: 1200px;
  margin: 30px auto 15px;
  font-size: 22px;
  font-weight: 700;
  color: var(--text-main);
  display: flex;
  align-items: center;
  gap: 8px;
}

.container {
  width: 90%;
  max-width: 1200px;
  margin: 0 auto 40px;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 30px;
  position: relative;
  z-index: 2;
}

.card {
  background: var(--card-bg);
  border-radius: 16px;
  overflow: hidden;
  box-shadow: var(--shadow-sm);
  border: 1px solid var(--border-light);
  transition: transform 0.3s cubic-bezier(0.165, 0.84, 0.44, 1), box-shadow 0.3s ease;
  display: flex;
  flex-direction: column;
}

.card:hover {
  transform: translateY(-6px);
  box-shadow: var(--shadow-lg);
}

.card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
}

.content {
  padding: 20px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
}

.content h2 {
  font-size: 18px;
  font-weight: 700;
  color: var(--text-main);
  margin-bottom: 6px;
}

.restaurant-name {
  font-size: 13px;
  color: var(--text-muted);
  margin-bottom: 12px;
  font-weight: 600;
}

.content p {
  font-size: 13px;
  color: var(--text-muted);
  line-height: 1.5;
  margin-bottom: 16px;
  flex-grow: 1;
}

.price {
  background: #fff7ed;
  color: #c2410c;
  border: 1px solid #ffedd5;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 14px;
  font-weight: 750;
  display: inline-flex;
  align-items: center;
  gap: 4px;
  width: max-content;
  margin-bottom: 18px;
}

.action-row {
  display: flex;
  gap: 10px;
  margin-top: auto;
}

.add-cart-btn {
  flex: 1.5;
  padding: 10px;
  border: none;
  background: var(--primary);
  color: white;
  font-size: 14px;
  font-weight: bold;
  border-radius: 8px;
  cursor: pointer;
  transition: background 0.2s ease;
  text-align: center;
  text-decoration: none;
  display: inline-block;
}

.add-cart-btn:hover {
  background: var(--primary-dark);
}

.remove-btn {
  flex: 1;
  padding: 10px;
  background: #fef2f2;
  border: 1px solid #fca5a5;
  color: var(--primary);
  font-size: 13px;
  font-weight: bold;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.2s ease;
  text-decoration: none;
  text-align: center;
  display: inline-block;
}

.remove-btn:hover {
  background: #fee2e2;
}

.empty-state {
  text-align: center;
  padding: 60px 20px;
  background: white;
  border: 1px solid var(--border-light);
  border-radius: 20px;
  max-width: 500px;
  margin: 30px auto;
  box-shadow: var(--shadow-sm);
  grid-column: 1 / -1;
}

.empty-state h3 {
  font-size: 22px;
  color: var(--text-main);
  margin-bottom: 10px;
}

.empty-state p {
  color: var(--text-muted);
  font-size: 14px;
  margin-bottom: 25px;
}

.btn-primary {
  display: inline-block;
  background: var(--primary);
  color: white;
  padding: 12px 30px;
  border-radius: 30px;
  text-decoration: none;
  font-weight: bold;
  transition: background 0.25s ease;
}

.btn-primary:hover {
  background: var(--primary-dark);
}

footer {
  background: #111827;
  color: #9ca3af;
  text-align: center;
  padding: 30px;
  font-size: 14px;
  margin-top: 60px;
}
</style>
</head>
<body>

<div class="food-bg-floating">
  <span style="left:5%; top:10%; animation-duration:12s;">🍕</span>
  <span style="left:88%; top:18%; animation-duration:15s;">🍔</span>
  <span style="left:12%; top:45%; animation-duration:11s;">🍟</span>
  <span style="left:82%; top:60%; animation-duration:14s;">🍣</span>
  <span style="left:5%; top:80%; animation-duration:16s;">🥗</span>
  <span style="left:92%; top:85%; animation-duration:13s;">🍰</span>
</div>

<header>
  <a href="home" class="logo"><span>🍽</span> Food Sprint</a>
  <nav>
    <a href="home">Home</a>
    <a href="wishlist">My Wishlist</a>
    <a href="cart.jsp" style="position:relative;">
      Cart
      <span class="cart-badge" style="<%=cartSizeCount > 0 ? "" : "display:none;"%>"><%=cartSizeCount%></span>
    </a>
  </nav>
</header>

<div class="page-title">
  <h1>❤️ My Saved Favorites</h1>
</div>

<!-- FAVORITE DISHES -->
<div class="section-subheading">🍕 Saved Food Items</div>
<div class="container">
<%
boolean hasDishes = wishlist != null && !wishlist.isEmpty();
if (hasDishes) {
    for (Menu menu : wishlist.values()) {
        Restaurant rest = restaurantDao.getRestaurant(menu.getRestaurantId());
        String restName = (rest != null) ? rest.getName() : "Partner Restaurant";
%>
    <div class="card">
        <img src="<%=request.getContextPath()%>/images/<%=menu.getImagePath()%>"
             alt="<%=menu.getItemName()%>"
             onerror="this.src='<%=request.getContextPath()%>/images/no-image.png';">
             
        <div class="content">
            <h2><%=menu.getItemName()%></h2>
            <div class="restaurant-name">🏪 <%=restName%></div>
            <p><%=menu.getDescription()%></p>
            <div class="price">💰 ₹ <%=menu.getPrice()%></div>
            
            <div class="action-row">
                <form action="callCartServlet" method="post" style="flex: 1.5; display: flex;">
                    <input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
                    <input type="hidden" name="restaurantId" value="<%=menu.getRestaurantId()%>">
                    <input type="hidden" name="quantity" value="1">
                    <input type="hidden" name="action" value="add">
                    <button type="submit" class="add-cart-btn">🛒 Add To Cart</button>
                </form>
                
                <a href="wishlist?action=remove&menuId=<%=menu.getMenuId()%>" class="remove-btn">Remove</a>
            </div>
        </div>
    </div>
<%
    }
} else {
%>
    <div class="empty-state" style="grid-column:1/-1;">
        <h3>No saved food items yet!</h3>
        <p>Explore menus and tap the ❤️ icon to save your favorite dishes here.</p>
    </div>
<%
}
%>
</div>

<!-- FAVORITE RESTAURANTS -->
<%
boolean hasFavRestaurants = favRestaurants != null && !favRestaurants.isEmpty();
if (hasFavRestaurants) {
%>
<div class="section-subheading">🏪 Saved Restaurants</div>
<div class="container">
<%
    for (Restaurant r : favRestaurants.values()) {
%>
    <div class="card">
        <img src="<%=request.getContextPath()%>/images/<%=r.getImagePath()%>"
             alt="<%=r.getName()%>"
             onerror="this.src='<%=request.getContextPath()%>/images/no-image.png';">
             
        <div class="content">
            <h2><%=r.getName()%></h2>
            <div class="restaurant-name">🍽️ <%=r.getCuisineType()%> &bull; ⭐ <%=r.getRating()%></div>
            <p>📍 <%=r.getAddress()%></p>
            
            <div class="action-row">
                <a href="menu?restaurantId=<%=r.getRestaurantId()%>" class="add-cart-btn">View Menu ➔</a>
                <a href="wishlist?type=restaurant&action=remove&restaurantId=<%=r.getRestaurantId()%>" class="remove-btn">Remove</a>
            </div>
        </div>
    </div>
<%
    }
%>
</div>
<%
}
%>

<% if (!hasDishes && !hasFavRestaurants) { %>
    <div style="text-align:center; margin-bottom:50px;">
        <a href="home" class="btn-primary">Browse Restaurants</a>
    </div>
<% } %>

<footer>
  🍽 Food Sprint | Fresh Food • Fast Delivery • Happy Customers
</footer>

</body>
</html>
