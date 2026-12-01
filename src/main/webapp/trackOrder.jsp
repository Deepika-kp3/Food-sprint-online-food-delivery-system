<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.tap.Model.Order"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.OrderItem"%>
<%@ page import="com.tap.Model.Menu"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>

<%
Order order = (Order) request.getAttribute("order");
Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
List<OrderItem> orderItems = (List<OrderItem>) request.getAttribute("orderItems");
Map<Integer, Menu> menuMap = (Map<Integer, Menu>) request.getAttribute("menuMap");

String status = (order != null) ? order.getStatus() : "Pending";
int activeStep = 1;
String step1Class = "active";
String step2Class = "";
String step3Class = "";
String step4Class = "";

String estTime = "30-40 mins";
String statusDescription = "Your order is placed and waiting for restaurant approval.";

if ("Preparing".equals(status)) {
    activeStep = 2;
    step1Class = "completed";
    step2Class = "active";
    estTime = "20-25 mins";
    statusDescription = "The chef is preparing your delicious meal with care.";
} else if ("Out For Delivery".equals(status)) {
    activeStep = 3;
    step1Class = "completed";
    step2Class = "completed";
    step3Class = "active";
    estTime = "5-10 mins";
    statusDescription = "Our delivery partner is riding like the wind to your doorstep!";
} else if ("Delivered".equals(status)) {
    activeStep = 4;
    step1Class = "completed";
    step2Class = "completed";
    step3Class = "completed";
    step4Class = "completed active";
    estTime = "Delivered";
    statusDescription = "Hope you enjoy your meal! Thank you for ordering with Food Sprint.";
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Food Sprint | Track Order #<%=order.getOrderId()%></title>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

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

* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: 'Poppins', sans-serif;
}

body {
  background: 
    radial-gradient(circle at 15% 20%, rgba(226, 55, 68, 0.15), transparent 40%),
    radial-gradient(circle at 85% 15%, rgba(255, 152, 0, 0.12), transparent 38%),
    radial-gradient(circle at 50% 90%, rgba(226, 55, 68, 0.1), transparent 45%),
    linear-gradient(160deg, #100b0b 0%, #171111 50%, #1e1313 100%);
  color: #fff;
  min-height: 100vh;
  padding: 30px 5%;
}

.back-btn {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: rgba(255, 255, 255, 0.08);
  border: 1px solid rgba(255, 255, 255, 0.15);
  color: white;
  padding: 10px 20px;
  border-radius: 30px;
  text-decoration: none;
  font-weight: 600;
  font-size: 14px;
  margin-bottom: 30px;
  transition: all 0.3s ease;
}

.back-btn:hover {
  background: var(--primary);
  border-color: var(--primary);
  box-shadow: 0 0 15px rgba(226, 55, 68, 0.4);
}

.grid-container {
  display: grid;
  grid-template-columns: 1.2fr 0.8fr;
  gap: 30px;
  align-items: start;
}

@media (max-width: 992px) {
  .grid-container {
    grid-template-columns: 1fr;
  }
}

/* Card base */
.glass-card {
  background: var(--card-bg);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border: 1px solid var(--card-border);
  border-radius: 20px;
  padding: 30px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.3);
  margin-bottom: 30px;
}

.header-row {
  display: flex;
  justify-content: space-between;
  align-items: center;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  padding-bottom: 20px;
  margin-bottom: 25px;
  flex-wrap: wrap;
  gap: 15px;
}

.header-row h1 {
  font-size: 26px;
  font-weight: 700;
  color: white;
}

.order-id-badge {
  background: rgba(255, 152, 0, 0.15);
  color: var(--accent-2);
  border: 1.5px solid var(--accent);
  padding: 6px 16px;
  border-radius: 20px;
  font-weight: bold;
  font-size: 14px;
}

/* Tracking Timeline styles */
.timeline-container {
  margin: 40px 0;
}

.timeline {
  display: flex;
  justify-content: space-between;
  position: relative;
  margin-bottom: 30px;
}

.timeline::before {
  content: '';
  position: absolute;
  top: 25px;
  left: 5%;
  right: 5%;
  height: 4px;
  background: rgba(255, 255, 255, 0.1);
  z-index: 1;
}

.timeline-progress {
  position: absolute;
  top: 25px;
  left: 5%;
  width: <%=(activeStep - 1) * 30%>%;
  height: 4px;
  background: linear-gradient(90deg, var(--primary), var(--accent));
  z-index: 2;
  transition: width 0.8s ease;
}

.timeline-step {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 25%;
  position: relative;
  z-index: 3;
}

.step-icon {
  width: 54px;
  height: 54px;
  border-radius: 50%;
  background: #221b1b;
  border: 3px solid rgba(255, 255, 255, 0.15);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  color: rgba(255, 255, 255, 0.4);
  transition: all 0.3s ease;
  box-shadow: 0 0 10px rgba(0,0,0,0.5);
}

.timeline-step.active .step-icon {
  background: var(--primary);
  border-color: var(--accent-2);
  color: white;
  animation: pulseShadow 2s infinite;
}

.timeline-step.completed .step-icon {
  background: var(--success);
  border-color: var(--success);
  color: white;
}

.step-label {
  margin-top: 12px;
  font-size: 13px;
  font-weight: 600;
  color: rgba(255, 255, 255, 0.5);
  text-align: center;
}

.timeline-step.active .step-label {
  color: var(--accent-2);
  font-weight: 700;
}

.timeline-step.completed .step-label {
  color: #4ade80;
}

@keyframes pulseShadow {
  0% { box-shadow: 0 0 0 0 rgba(226, 55, 68, 0.5); }
  70% { box-shadow: 0 0 0 10px rgba(226, 55, 68, 0); }
  100% { box-shadow: 0 0 0 0 rgba(226, 55, 68, 0); }
}

.status-summary {
  background: rgba(255, 255, 255, 0.03);
  border: 1px solid rgba(255, 255, 255, 0.05);
  border-radius: 12px;
  padding: 20px;
  display: flex;
  align-items: center;
  gap: 20px;
}

.est-delivery {
  text-align: center;
  min-width: 140px;
  border-right: 1px solid rgba(255, 255, 255, 0.1);
  padding-right: 20px;
}

.est-delivery h4 {
  font-size: 11px;
  color: #888;
  text-transform: uppercase;
  letter-spacing: 1px;
  margin-bottom: 5px;
}

.est-delivery p {
  font-size: 20px;
  font-weight: 700;
  color: var(--accent-2);
}

.status-message h3 {
  font-size: 16px;
  color: white;
  margin-bottom: 4px;
}

.status-message p {
  font-size: 13px;
  color: #aaa;
  line-height: 18px;
}

/* Map Simulation Styles */
.map-container {
  height: 280px;
  border-radius: 15px;
  background: #151111;
  position: relative;
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.08);
  margin-top: 25px;
}

.map-bg {
  position: absolute;
  inset: 0;
  opacity: 0.15;
  background-image: 
    radial-gradient(circle, #fff 10%, transparent 11%),
    linear-gradient(rgba(255,255,255,0.05) 1px, transparent 1px),
    linear-gradient(90deg, rgba(255,255,255,0.05) 1px, transparent 1px);
  background-size: 20px 20px;
}

.map-route {
  position: absolute;
  top: 50%;
  left: 15%;
  right: 15%;
  height: 4px;
  background: rgba(255, 255, 255, 0.1);
  transform: translateY(-50%);
}

.map-route-fill {
  position: absolute;
  top: 50%;
  left: 15%;
  height: 4px;
  background: linear-gradient(90deg, var(--primary), var(--accent));
  transform: translateY(-50%);
  z-index: 2;
  transition: width 1s ease;
  <% if ("Pending".equals(status) || "Preparing".equals(status)) { %>
    width: 0%;
  <% } else if ("Out For Delivery".equals(status)) { %>
    width: 50%;
    animation: deliverProgress 12s infinite linear;
  <% } else if ("Delivered".equals(status)) { %>
    width: 70%;
  <% } %>
}

@keyframes deliverProgress {
  0% { width: 0%; }
  100% { width: 70%; }
}

.map-pin {
  position: absolute;
  top: 50%;
  transform: translate(-50%, -50%);
  z-index: 3;
  display: flex;
  flex-direction: column;
  align-items: center;
}

.map-pin.restaurant {
  left: 15%;
}

.map-pin.destination {
  left: 85%;
}

.pin-icon {
  width: 44px;
  height: 44px;
  border-radius: 50%;
  background: #251d1d;
  border: 2.5px solid var(--accent);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  box-shadow: 0 5px 15px rgba(0,0,0,0.5);
}

.map-pin.destination .pin-icon {
  border-color: var(--success);
}

.pin-label {
  margin-top: 8px;
  font-size: 11px;
  font-weight: 600;
  color: #fff;
  white-space: nowrap;
  background: rgba(0,0,0,0.8);
  padding: 3px 8px;
  border-radius: 10px;
  border: 1px solid rgba(255,255,255,0.1);
}

.rider-scooter {
  position: absolute;
  top: 50%;
  font-size: 28px;
  transform: translate(-50%, -85%);
  z-index: 4;
  text-shadow: 0 4px 10px rgba(0,0,0,0.5);
  
  <% if ("Pending".equals(status) || "Preparing".equals(status)) { %>
    left: 15%;
  <% } else if ("Out For Delivery".equals(status)) { %>
    left: 15%;
    animation: rideScooter 12s infinite linear;
  <% } else if ("Delivered".equals(status)) { %>
    left: 85%;
  <% } %>
}

@keyframes rideScooter {
  0% { left: 15%; transform: translate(-50%, -85%) scaleX(1); }
  90% { left: 85%; transform: translate(-50%, -85%) scaleX(1); }
  95% { left: 85%; transform: translate(-50%, -85%) scaleX(-1); }
  100% { left: 85%; transform: translate(-50%, -85%) scaleX(-1); }
}

/* Order Summary Column */
.summary-heading {
  font-size: 18px;
  font-weight: 600;
  color: white;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
  padding-bottom: 12px;
  margin-bottom: 18px;
}

.info-item {
  display: flex;
  margin-bottom: 14px;
  font-size: 13px;
  line-height: 20px;
}

.info-label {
  min-width: 110px;
  color: #888;
  font-weight: 500;
}

.info-value {
  color: white;
  font-weight: 600;
}

.dish-list {
  margin-top: 15px;
}

.dish-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px dashed rgba(255,255,255,0.08);
}

.dish-details {
  display: flex;
  align-items: center;
  gap: 12px;
}

.dish-img {
  width: 44px;
  height: 44px;
  border-radius: 8px;
  object-fit: cover;
  border: 1px solid rgba(255,255,255,0.1);
}

.dish-name {
  font-weight: 600;
  font-size: 13px;
  color: white;
}

.dish-qty {
  font-size: 11px;
  color: #888;
}

.dish-total {
  font-weight: bold;
  color: var(--accent-2);
  font-size: 13px;
}

.total-row {
  display: flex;
  justify-content: space-between;
  margin-top: 18px;
  font-size: 15px;
  font-weight: bold;
}

.total-row .val {
  color: #ff5722;
  font-size: 18px;
}
</style>
</head>
<body>

<a href="myOrders" class="back-btn">← Back to My Orders</a>

<div class="grid-container">

    <!-- LEFT COLUMN: Timeline and Map -->
    <div>
        <div class="glass-card">
            <div class="header-row">
                <div>
                    <h1 style="margin-bottom: 4px;">Order Status</h1>
                    <p style="font-size: 12px; color: #888;">Order Date: <%=order.getOrderDate()%></p>
                </div>
                <span class="order-id-badge">Order ID: #<%=order.getOrderId()%></span>
            </div>

            <!-- Timeline -->
            <div class="timeline-container">
                <div class="timeline">
                    <div class="timeline-progress"></div>
                    
                    <div class="timeline-step <%=step1Class%>">
                        <div class="step-icon">📦</div>
                        <div class="step-label">Order Placed</div>
                    </div>
                    
                    <div class="timeline-step <%=step2Class%>">
                        <div class="step-icon">👨‍🍳</div>
                        <div class="step-label">Preparing</div>
                    </div>
                    
                    <div class="timeline-step <%=step3Class%>">
                        <div class="step-icon">🛵</div>
                        <div class="step-label">On The Way</div>
                    </div>
                    
                    <div class="timeline-step <%=step4Class%>">
                        <div class="step-icon">🍔</div>
                        <div class="step-label">Delivered</div>
                    </div>
                </div>
            </div>

            <!-- Status banner summary -->
            <div class="status-summary">
                <div class="est-delivery">
                    <h4>Est. Delivery</h4>
                    <p><%=estTime%></p>
                </div>
                <div class="status-message">
                    <h3>Status update</h3>
                    <p><%=statusDescription%></p>
                </div>
            </div>

            <!-- Simulated live tracking map -->
            <div class="map-container">
                <div class="map-bg"></div>
                <div class="map-route"></div>
                <div class="map-route-fill"></div>
                
                <!-- Restaurant Pin -->
                <div class="map-pin restaurant">
                    <div class="pin-icon">🏪</div>
                    <div class="pin-label"><%=restaurant != null ? restaurant.getName() : "Restaurant"%></div>
                </div>
                
                <!-- Delivery Scooter Icon -->
                <div class="rider-scooter">🛵</div>
                
                <!-- Destination Pin -->
                <div class="map-pin destination">
                    <div class="pin-icon">🏠</div>
                    <div class="pin-label">Your Home</div>
                </div>
            </div>
        </div>
    </div>

    <!-- RIGHT COLUMN: Order summary details -->
    <div>
        <!-- Delivery info -->
        <div class="glass-card">
            <h3 class="summary-heading">Delivery Details</h3>
            <div class="info-item">
                <span class="info-label">Deliver to</span>
                <span class="info-value">Your Saved Address</span>
            </div>
            <div class="info-item" style="flex-direction: column; margin-bottom: 20px;">
                <span class="info-label" style="margin-bottom: 4px;">Address details</span>
                <span class="info-value" style="font-weight: 500; font-size: 12px; color: #ccc; line-height: 18px;">
                    📍 <%=order.getPaymentMethod().equals("Cash On Delivery") ? "Address Provided at Checkout" : "Your Profile Saved Location"%>
                </span>
            </div>
            <div class="info-item">
                <span class="info-label">Payment Mode</span>
                <span class="info-value"><%=order.getPaymentMethod()%></span>
            </div>
            <div class="info-item">
                <span class="info-label">Order Status</span>
                <span class="info-value" style="color: var(--accent-2);"><%=order.getStatus()%></span>
            </div>
        </div>

        <!-- Receipt list -->
        <div class="glass-card">
            <h3 class="summary-heading">Items Ordered</h3>
            
            <div class="dish-list">
                <%
                if (orderItems != null && !orderItems.isEmpty()) {
                    for (OrderItem item : orderItems) {
                        Menu menu = (menuMap != null) ? menuMap.get(item.getMenuId()) : null;
                        String dishName = (menu != null) ? menu.getItemName() : "Food Item";
                        String imagePath = (menu != null) ? menu.getImagePath() : "";
                %>
                <div class="dish-item">
                    <div class="dish-details">
                        <% if (imagePath != null && !imagePath.isEmpty()) { %>
                            <img class="dish-img" src="<%=request.getContextPath()%>/images/<%=imagePath%>" onerror="this.src='<%=request.getContextPath()%>/images/no-image.png';">
                        <% } else { %>
                            <div class="dish-img" style="background: rgba(255,255,255,0.05); display:flex; align-items:center; justify-content:center; font-size:18px;">🍽</div>
                        <% } %>
                        <div>
                            <div class="dish-name"><%=dishName%></div>
                            <div class="dish-qty">Qty: <%=item.getQuantity()%> × ₹<%=menu != null ? menu.getPrice() : item.getItemTotal() / item.getQuantity()%></div>
                        </div>
                    </div>
                    <div class="dish-total">₹<%=item.getItemTotal()%></div>
                </div>
                <%
                    }
                } else {
                %>
                <p style="font-size: 13px; color: #888;">No order item records found.</p>
                <% } %>
            </div>

            <div class="total-row">
                <span>Total Amount Paid</span>
                <span class="val">₹<%=order.getTotalAmount()%></span>
            </div>
        </div>
    </div>

</div>

</body>
</html>
