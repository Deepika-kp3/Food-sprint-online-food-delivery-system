<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.tap.Model.Cart"%>
<%@ page import="com.tap.Model.CartItem"%>
<%@ page import="java.util.*"%>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl, com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.User"%>

<%
Cart cart = (Cart)session.getAttribute("cart");
Integer restaurantId = (Integer)session.getAttribute("restaurantId");

double grandTotal = 0;
double deliveryFee = 40;
double platformFee = 10;

int deliveryTime = 30; // default estimated delivery time
if (restaurantId != null) {
    RestaurantDaoImpl restaurantDao = new RestaurantDaoImpl();
    Restaurant restaurant = restaurantDao.getRestaurant(restaurantId);
    if (restaurant != null) {
        deliveryTime = restaurant.getDeliveryTime();
    }
}

if(cart != null && !cart.getItems().isEmpty()){
    for(CartItem item : cart.getItems().values()){
        grandTotal += item.getTotalPrice();
    }
}

double finalAmount = grandTotal + deliveryFee + platformFee;

session.setAttribute("finalAmount", finalAmount);

User loggedInUser = (User) session.getAttribute("user");
String prefillName = (loggedInUser != null && loggedInUser.getName() != null) ? loggedInUser.getName() : "";
String prefillEmail = (loggedInUser != null && loggedInUser.getEmail() != null) ? loggedInUser.getEmail() : "";
String prefillAddress = (loggedInUser != null && loggedInUser.getAddress() != null) ? loggedInUser.getAddress() : "";
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Food Sprint | Checkout</title>
<script src="https://checkout.razorpay.com/v1/checkout.js"></script>

<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{

background:
linear-gradient(rgba(0,0,0,.70),rgba(0,0,0,.70)),
url("https://images.unsplash.com/photo-1504674900247-0877df9cc836?auto=format&fit=crop&w=1800&q=80");

background-size:cover;
background-position:center;
background-attachment:fixed;

min-height:100vh;

}

.header{

width:100%;
padding:22px 60px;

display:flex;
justify-content:space-between;
align-items:center;

background:rgba(0,0,0,.35);

backdrop-filter:blur(12px);

color:white;

}

.logo{

font-size:32px;
font-weight:bold;
color:#ff6b35;

}

.tagline{

font-size:18px;
opacity:.9;

}

.container{

width:92%;
max-width:1400px;

margin:40px auto;

display:flex;

gap:35px;

align-items:flex-start;

}

.left{

width:60%;

background:rgba(18,18,18,.95);

padding:35px;

border-radius:22px;

backdrop-filter:blur(15px);

box-shadow:0 15px 40px rgba(0,0,0,.35);

}

.right{

width:40%;

background:rgba(18,18,18,.95);

padding:35px;

border-radius:22px;

backdrop-filter:blur(15px);

box-shadow:0 15px 40px rgba(0,0,0,.35);

position:sticky;

top:25px;

}

.banner{

background:linear-gradient(90deg,#ff5722,#ff9800);

padding:18px;

border-radius:15px;

color:white;

margin-bottom:25px;

display:flex;

justify-content:space-between;

align-items:center;

}

.banner h2{

font-size:28px;

}

.banner span{

font-size:15px;

}

.section-title{

font-size:28px;

font-weight:600;

color:#fff;

margin-bottom:20px;

}

label{

display:block;

margin-top:18px;

font-weight:600;

color:#ddd;

}

input,
textarea,
select{

width:100%;

padding:14px;

margin-top:8px;

border:1px solid #333;
background:#111;
color:#fff;

border-radius:12px;

font-size:15px;

outline:none;

transition:.3s;

}

input:focus,
textarea:focus,
select:focus{

border-color:#ff6b35;

box-shadow:0 0 12px rgba(255,107,53,.25);

}

textarea{

height:110px;

resize:none;

}

table{

width:100%;

border-collapse:collapse;

margin-top:20px;

}

table th{

background:#ff6b35;

color:white;

padding:15px;

}

table td{
    padding:15px;
    border-bottom:1px solid rgba(255,255,255,.08);
    color:#ffffff;
}

.bill{

margin-top:25px;

}

.bill p{
    display:flex;
    justify-content:space-between;
    margin:15px 0;
    font-size:16px;
    color:#ffffff;
}

.bill span{
    color:#ffffff;
}

.bill p span{
    color:#ffffff;
}

.bill,
.bill p,
.bill span,
.bill td{
    color:#ffffff !important;
}

.total{
    color:#ff6b35;
    font-size:22px;
    font-weight:bold;
}

.total span{
    color:#ff6b35;
}

.right{
    color:#ffffff;
}

.right table{
    color:#ffffff;
}

.right td{
    color:#ffffff !important;
}

.right p{
    color:#ffffff;
}

.right span{
    color:#ffffff;
}

.right h2,
.right h3{
    color:#ffffff;
}

.total{

font-size:22px;

font-weight:bold;

color:#ff5722;

}

.total{
    color:#ff6b35 !important;
    font-size:22px;
    font-weight:700;
}

.total span{
    color:#ff6b35 !important;
}

button{

width:100%;

padding:16px;

margin-top:30px;

border:none;

border-radius:12px;

background:linear-gradient(90deg,#ff5722,#ff9800);

color:white;

font-size:20px;

font-weight:bold;

cursor:pointer;

transition:.3s;

}

button:hover{

transform:translateY(-3px);

box-shadow:0 10px 25px rgba(255,87,34,.5);

}

.empty{

text-align:center;

padding:120px;

font-size:25px;

color:white;

}

.empty a{

display:inline-block;

margin-top:25px;

padding:12px 25px;

background:#ff6b35;

color:white;

text-decoration:none;

border-radius:8px;

}

.footer{

margin-top:40px;

text-align:center;

color:white;

opacity:.8;

padding-bottom:20px;

}

</style>

</head>
<body>

<%
if(cart==null || cart.getItems().isEmpty()){
%>

<div class="empty">

<h2>🛒 Your Cart is Empty</h2>

<a href="home">
Continue Shopping
</a>

</div>

<%
}else{
%>

<div class="header">

<div class="logo">
🍔 Food Sprint
</div>

<div class="tagline">
🛵 Fast Delivery • Fresh Food • Secure Payment
</div>

</div>

<div class="container">

<!-- LEFT SIDE -->

<div class="left">

<div class="banner">

<div>

<h2>🚚 Checkout</h2>

<span>Delivering Happiness to Your Doorstep</span>

</div>

<div style="font-size:55px;">
🍕
</div>

</div>

<h2 class="section-title">

Delivery Information

</h2>

<form action="Checkout" method="post" id="checkoutForm">

<input type="hidden" name="razorpayPaymentId" id="razorpayPaymentId" value="">
<input type="hidden" name="paymentStatus" id="paymentStatus" value="Pending">

<label>

👤 Full Name

</label>

<input
type="text"
name="fullName"
value="<%=prefillName%>" placeholder="Enter your full name"
required>

<label>

📱 Mobile Number

</label>

<input
type="text"
name="mobile"
placeholder="Enter mobile number"
required>

<label>

📍 Delivery Address

</label>

<textarea
name="address"
placeholder="Enter complete delivery address"
required><%=prefillAddress%></textarea>

<label>

💳 Payment Method

</label>

<select name="paymentMode">

<option value="Razorpay" selected>

💳 Pay Online via Razorpay (UPI / Cards / NetBanking)

</option>

<option value="Cash On Delivery">

💵 Cash On Delivery

</option>

<option value="UPI">

📲 UPI

</option>

<option value="Credit Card">

💳 Credit Card

</option>

<option value="Debit Card">

💳 Debit Card

</option>

</select>
<button type="submit" id="placeOrderBtn">

🚀 Place Order

</button>

</form>

<!-- Payment Simulation Modal -->
<div id="paymentModal" style="display: none; position: fixed; inset: 0; background: rgba(0,0,0,0.85); backdrop-filter: blur(8px); -webkit-backdrop-filter: blur(8px); z-index: 10000; justify-content: center; align-items: center; padding: 20px;">
    <div style="background: rgba(26, 26, 26, 0.95); border: 1.5px solid rgba(255,255,255,0.1); border-radius: 24px; width: 100%; max-width: 480px; padding: 35px; color: white; box-shadow: 0 25px 60px rgba(0,0,0,0.6); text-align: center; position: relative; backdrop-filter: blur(10px);">
        
        <!-- Header -->
        <h3 id="modalTitle" style="color: #ff6b35; font-size: 24px; margin-bottom: 22px; font-weight: 600;">Secure Payment Simulator</h3>
        
        <!-- UPI Section -->
        <div id="upiSection" style="display: none;">
            <p style="margin-bottom: 18px; font-size: 14px; color: #bbb; line-height: 20px;">Scan the QR Code below using any UPI application (GPay, PhonePe, Paytm, BHIM) to complete your transaction.</p>
            <div style="background: white; padding: 18px; border-radius: 16px; display: inline-block; margin-bottom: 18px; box-shadow: 0 8px 24px rgba(0,0,0,0.2);">
                <div style="width: 180px; height: 180px; background: #fff; display: flex; align-items: center; justify-content: center; position: relative;">
                    <div style="display: grid; grid-template-columns: repeat(6, 1fr); gap: 4px; width: 150px; height: 150px;">
                        <!-- top left block -->
                        <div style="background: #111; grid-column: 1/3; grid-row: 1/3; border-radius: 2px;"></div>
                        <div style="background: transparent;"></div>
                        <!-- top right block -->
                        <div style="background: #111; grid-column: 5/7; grid-row: 1/3; border-radius: 2px;"></div>
                        <!-- empty middle -->
                        <div style="background: transparent; grid-column: 1/7; grid-row: 3/5; display: flex; justify-content: center; align-items: center; font-weight: bold; color: #ff5722; font-size: 22px; font-family: 'Poppins', sans-serif; letter-spacing: 1px;">UPI</div>
                        <!-- bottom left block -->
                        <div style="background: #111; grid-column: 1/3; grid-row: 5/7; border-radius: 2px;"></div>
                        <div style="background: #111; border-radius: 2px;"></div>
                        <div style="background: transparent;"></div>
                        <div style="background: #111; border-radius: 2px;"></div>
                    </div>
                </div>
            </div>
            <p style="color: #ff9800; font-size: 18px; font-weight: 700; margin-bottom: 8px;">Amount: ₹<span class="payAmount">0.00</span></p>
            <p style="color: #888; font-size: 12px; margin-bottom: 25px;">Code expires in: <span id="upiTimer" style="font-weight: bold; color: #ff5252;">02:00</span></p>
            <button type="button" id="upiPayBtn" style="background: #16a34a; margin-top: 0; padding: 14px; border-radius: 12px; font-size: 16px; box-shadow: 0 4px 15px rgba(22, 163, 74, 0.4); color: white; border: none; cursor: pointer; font-weight: bold; width: 100%;">✓ Mock Scan & Pay</button>
        </div>

        <!-- Card Section -->
        <div id="cardSection" style="display: none;">
            <!-- Interactive Card Widget -->
            <div id="flipCard" style="width: 100%; height: 180px; perspective: 1000px; margin-bottom: 25px;">
                <div id="flipCardInner" style="position: relative; width: 100%; height: 100%; transition: transform 0.6s; transform-style: preserve-3d; border-radius: 16px; box-shadow: 0 10px 25px rgba(0,0,0,0.5);">
                    <!-- Front Side -->
                    <div style="position: absolute; width: 100%; height: 100%; backface-visibility: hidden; background: linear-gradient(135deg, #1e1e1e, #3a2e2e, #1a1515); border-radius: 16px; padding: 22px; text-align: left; display: flex; flex-direction: column; justify-content: space-between; border: 1px solid rgba(255,255,255,0.08);">
                        <div style="display: flex; justify-content: space-between; align-items: center;">
                            <span style="font-size: 13px; letter-spacing: 1.5px; color: #ff6b35; font-weight: 700;">FOOD SPRINT</span>
                            <span style="font-size: 26px;">💳</span>
                        </div>
                        <div id="cardNoDisplay" style="font-family: monospace; font-size: 18px; letter-spacing: 3px; color: white; margin: 15px 0;">•••• •••• •••• ••••</div>
                        <div style="display: flex; justify-content: space-between; font-size: 11px; color: #ccc;">
                            <div>
                                <div style="font-size: 8px; color: #888; letter-spacing: 0.5px;">CARD HOLDER</div>
                                <div id="cardHolderDisplay" style="font-weight: 600; letter-spacing: 0.5px;">YOUR NAME</div>
                            </div>
                            <div>
                                <div style="font-size: 8px; color: #888; letter-spacing: 0.5px;">EXPIRES</div>
                                <div id="cardExpiryDisplay" style="font-weight: 600;">MM/YY</div>
                            </div>
                        </div>
                    </div>
                    <!-- Back Side -->
                    <div style="position: absolute; width: 100%; height: 100%; backface-visibility: hidden; background: linear-gradient(135deg, #141414, #2a2020); border-radius: 16px; transform: rotateY(180deg); display: flex; flex-direction: column; justify-content: space-between; padding: 20px 0; border: 1px solid rgba(255,255,255,0.08);">
                        <div style="width: 100%; height: 38px; background: #000; margin-top: 5px;"></div>
                        <div style="padding: 0 22px; text-align: right; display: flex; flex-direction: column; align-items: flex-end; margin-top: 5px;">
                            <span style="font-size: 8px; color: #888; margin-bottom: 3px; letter-spacing: 0.5px;">CVV</span>
                            <div id="cardCvvDisplay" style="background: white; color: black; padding: 5px 12px; font-family: monospace; font-size: 13px; border-radius: 4px; width: 65px; text-align: center; font-weight: bold;">•••</div>
                        </div>
                        <div style="font-size: 9px; color: #555; text-align: center; margin-top: 5px; letter-spacing: 0.5px;">FOOD SPRINT SIMULATOR GATEWAY</div>
                    </div>
                </div>
            </div>

            <!-- Form -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 14px; text-align: left;">
                <div style="grid-column: 1/3;">
                    <label style="margin-top: 0; font-size: 11px; color: #aaa; font-weight: 600;">Card Number</label>
                    <input type="text" id="cardNoInput" placeholder="4111 2222 3333 4444" maxlength="19" style="padding: 10px 14px; font-size: 13px; margin-top: 5px; background: rgba(255,255,255,0.06); color: white; border: 1.5px solid rgba(255,255,255,0.12); border-radius: 8px;">
                </div>
                <div style="grid-column: 1/3;">
                    <label style="margin-top: 0; font-size: 11px; color: #aaa; font-weight: 600;">Card Holder Name</label>
                    <input type="text" id="cardHolderInput" placeholder="John Doe" style="padding: 10px 14px; font-size: 13px; margin-top: 5px; background: rgba(255,255,255,0.06); color: white; border: 1.5px solid rgba(255,255,255,0.12); border-radius: 8px;">
                </div>
                <div>
                    <label style="margin-top: 0; font-size: 11px; color: #aaa; font-weight: 600;">Expiry Date</label>
                    <input type="text" id="cardExpiryInput" placeholder="MM/YY" maxlength="5" style="padding: 10px 14px; font-size: 13px; margin-top: 5px; background: rgba(255,255,255,0.06); color: white; border: 1.5px solid rgba(255,255,255,0.12); border-radius: 8px;">
                </div>
                <div>
                    <label style="margin-top: 0; font-size: 11px; color: #aaa; font-weight: 600;">CVV</label>
                    <input type="password" id="cardCvvInput" placeholder="•••" maxlength="3" style="padding: 10px 14px; font-size: 13px; margin-top: 5px; background: rgba(255,255,255,0.06); color: white; border: 1.5px solid rgba(255,255,255,0.12); border-radius: 8px;">
                </div>
            </div>
            <button type="button" id="cardPayBtn" style="background: #ff5722; margin-top: 25px; padding: 14px; border-radius: 12px; font-size: 16px; box-shadow: 0 4px 15px rgba(255, 87, 34, 0.4); color: white; border: none; cursor: pointer; font-weight: bold; width: 100%;">Pay ₹<span class="payAmount">0.00</span></button>
        </div>

        <!-- Processing / Loader State -->
        <div id="loaderSection" style="display: none; padding: 30px 0;">
            <div id="spinner" style="width: 60px; height: 60px; border: 5px solid rgba(255,255,255,0.1); border-top-color: #ff6b35; border-radius: 50%; animation: spin 1s infinite linear; margin: 0 auto 25px;"></div>
            <div id="successCheck" style="display: none; width: 60px; height: 60px; background: #16a34a; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 30px; color: white; margin: 0 auto 25px; animation: popIn .5s cubic-bezier(0.175, 0.885, 0.32, 1.275);">✓</div>
            <p id="loaderMessage" style="font-size: 18px; font-weight: bold; color: white; margin-bottom: 10px;">Connecting to payment gateway...</p>
            <p id="loaderSub" style="font-size: 13px; color: #777;">Please do not refresh this page.</p>
        </div>

        <!-- Close Button -->
        <button type="button" id="closeModalBtn" style="position: absolute; top: 18px; right: 18px; background: transparent; border: none; font-size: 22px; color: #888; cursor: pointer; width: 30px; height: 30px; display: flex; align-items: center; justify-content: center; outline: none; transition: color 0.2s ease;">✕</button>
    </div>
</div>

<style>
@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}
@keyframes popIn {
    0% { transform: scale(0); opacity: 0; }
    100% { transform: scale(1); opacity: 1; }
}
#closeModalBtn:hover {
    color: white !important;
}
</style>

</div>

<!-- RIGHT SIDE -->

<div class="right">

<h2 class="section-title">

🧾 Order Summary

</h2>

<table>

<tr>

<th>Item</th>

<th>Qty</th>

<th>Total</th>

</tr>

<%

for(CartItem item : cart.getItems().values()){

%>

<tr>

<td>

🍽 <%=item.getName()%>

</td>

<td>

<%=item.getQuantity()%>

</td>

<td>

₹ <%=item.getTotalPrice()%>

</td>

</tr>

<%

}

%>

</table>

<div class="bill">

<p>

<span>🛒 Item Total</span>

<span>

₹ <%=grandTotal%>

</span>

</p>

<p>

<span>🚚 Delivery Fee</span>

<span>

₹ <%=deliveryFee%>

</span>

</p>

<p>

<span>💳 Platform Fee</span>

<span>

₹ <%=platformFee%>

</span>

</p>

<hr style="margin:18px 0;border:none;border-top:1px solid rgba(255,255,255,.15);">

<p class="total">

<span>

💰 Grand Total

</span>

<span>

₹ <%=finalAmount%>

</span>

</p>

<p style="margin-top:15px; background:rgba(255, 152, 0, 0.1); border: 1px dashed rgba(255, 152, 0, 0.3); padding:10px 15px; border-radius:8px; display:flex; align-items:center; gap:8px; width: 100%;">
<span style="font-size:18px;">🕒</span>
<span style="font-size:14px;color:#ffd54f;font-weight:600;">Estimated Delivery Time: <%=deliveryTime%> mins</span>
</p>

</div>

<div style="margin-top:25px;
background:#161616;
border:1px solid rgba(255,255,255,.08);
color:#fff;
padding:18px;
border-radius:12px;
line-height:28px;">

<h3 style="color:#ff5722;margin-bottom:10px;">

🎉 Why Food Sprint?

</h3>

<p>

✅ Fresh & Hygienic Food

</p>

<p>

🛵 Fast Delivery

</p>

<p>

⭐ Trusted Restaurants

</p>

<p>

🔒 Secure Payments

</p>

</div>

</div>

</div>

<div class="footer">

<h3>

🍔 Food Sprint

</h3>

<p>

Delivering Happiness • Fresh Food • Fast Service

</p>

<p>

© 2026 Food Sprint. All Rights Reserved.

</p>

</div>

<%

}

%>

<script>
document.addEventListener('DOMContentLoaded', () => {
    const form = document.querySelector('form[action="Checkout"]');
    const paymentModal = document.getElementById('paymentModal');
    const upiSection = document.getElementById('upiSection');
    const cardSection = document.getElementById('cardSection');
    const loaderSection = document.getElementById('loaderSection');
    const closeModalBtn = document.getElementById('closeModalBtn');
    const modalTitle = document.getElementById('modalTitle');
    const upiTimer = document.getElementById('upiTimer');
    const payAmountEls = document.querySelectorAll('.payAmount');
    
    // Amount from JSP
    const totalAmount = "<%=finalAmount%>";
    payAmountEls.forEach(el => el.textContent = totalAmount);

    let isSimulating = false;
    let upiCountdown = null;

    form.addEventListener('submit', function(e) {
        const paymentMode = form.querySelector('select[name="paymentMode"]').value;
        if (paymentMode === 'Cash On Delivery') {
            return;
        }
        if (paymentMode === 'Razorpay') {
            e.preventDefault();
            payWithRazorpay();
            return;
        }
        if (false) {
            // Cash on delivery proceeds instantly
            return;
        }

        // Prevent submit for card/UPI to show simulation
        e.preventDefault();

        // Show Modal
        paymentModal.style.display = 'flex';
        loaderSection.style.display = 'none';
        closeModalBtn.style.display = 'flex';
        isSimulating = true;

        if (paymentMode === 'UPI') {
            modalTitle.textContent = '📲 UPI Payment Simulator';
            upiSection.style.display = 'block';
            cardSection.style.display = 'none';
            startUPITimer();
        } else {
            modalTitle.textContent = '💳 Card Payment Simulator';
            upiSection.style.display = 'none';
            cardSection.style.display = 'block';
            resetCardWidget();
        }
    });

    closeModalBtn.addEventListener('click', () => {
        if (!isSimulating) return;
        paymentModal.style.display = 'none';
        clearInterval(upiCountdown);
    });

    // Card Flipping & Masking Interactive Logic
    const flipCardInner = document.getElementById('flipCardInner');
    const cardNoInput = document.getElementById('cardNoInput');
    const cardHolderInput = document.getElementById('cardHolderInput');
    const cardExpiryInput = document.getElementById('cardExpiryInput');
    const cardCvvInput = document.getElementById('cardCvvInput');

    const cardNoDisplay = document.getElementById('cardNoDisplay');
    const cardHolderDisplay = document.getElementById('cardHolderDisplay');
    const cardExpiryDisplay = document.getElementById('cardExpiryDisplay');
    const cardCvvDisplay = document.getElementById('cardCvvDisplay');

    function resetCardWidget() {
        flipCardInner.style.transform = 'rotateY(0deg)';
        cardNoDisplay.textContent = '•••• •••• •••• ••••';
        cardHolderDisplay.textContent = 'YOUR NAME';
        cardExpiryDisplay.textContent = 'MM/YY';
        cardCvvDisplay.textContent = '•••';
        cardNoInput.value = '';
        cardHolderInput.value = '';
        cardExpiryInput.value = '';
        cardCvvInput.value = '';
    }

    cardNoInput.addEventListener('input', (e) => {
        let value = e.target.value.replace(/\D/g, '');
        let formatted = '';
        for (let i = 0; i < value.length; i++) {
            if (i > 0 && i % 4 === 0) formatted += ' ';
            formatted += value[i];
        }
        e.target.value = formatted;
        cardNoDisplay.textContent = formatted || '•••• •••• •••• ••••';
    });

    cardHolderInput.addEventListener('input', (e) => {
        cardHolderDisplay.textContent = e.target.value.toUpperCase() || 'YOUR NAME';
    });

    cardExpiryInput.addEventListener('input', (e) => {
        let value = e.target.value.replace(/\D/g, '');
        if (value.length > 2) {
            value = value.substring(0, 2) + '/' + value.substring(2);
        }
        e.target.value = value;
        cardExpiryDisplay.textContent = value || 'MM/YY';
    });

    cardCvvInput.addEventListener('focus', () => {
        flipCardInner.style.transform = 'rotateY(180deg)';
    });

    cardCvvInput.addEventListener('blur', () => {
        flipCardInner.style.transform = 'rotateY(0deg)';
    });

    cardCvvInput.addEventListener('input', (e) => {
        cardCvvDisplay.textContent = '•'.repeat(e.target.value.length) || '•••';
    });

    // Start UPI QR expiration timer
    function startUPITimer() {
        clearInterval(upiCountdown);
        let time = 120; // 2 minutes
        upiCountdown = setInterval(() => {
            const min = Math.floor(time / 60).toString().padStart(2, '0');
            const sec = (time % 60).toString().padStart(2, '0');
            upiTimer.textContent = `${min}:${sec}`;
            if (time <= 0) {
                clearInterval(upiCountdown);
                alert("Payment QR Code expired. Please try again.");
                paymentModal.style.display = 'none';
            }
            time--;
        }, 1000);
    }

    // Trigger Payment processing animation
    const upiPayBtn = document.getElementById('upiPayBtn');
    const cardPayBtn = document.getElementById('cardPayBtn');

    upiPayBtn.addEventListener('click', startPaymentProcessing);
    cardPayBtn.addEventListener('click', () => {
        // Validate card fields
        if (!cardNoInput.value || !cardHolderInput.value || !cardExpiryInput.value || !cardCvvInput.value) {
            alert('Please fill out all card details correctly.');
            return;
        }
        startPaymentProcessing();
    });

    function payWithRazorpay() {
        const fullName = form.querySelector('input[name="fullName"]').value || "Customer";
        const mobile = form.querySelector('input[name="mobile"]').value || "9999999999";
        const amountInPaise = Math.round(parseFloat("<%=finalAmount%>") * 100);

        const rzpOptions = {
            "key": "rzp_test_51NgFoodSprintDemo",
            "amount": amountInPaise,
            "currency": "INR",
            "name": "Food Sprint",
            "description": "Order Payment",
            "image": "https://cdn-icons-png.flaticon.com/512/3075/3075977.png",
            "prefill": {
                "name": fullName,
                "contact": mobile,
                "email": "<%=prefillEmail%>"
            },
            "theme": {
                "color": "#ff6b35"
            },
            "handler": function (response) {
                document.getElementById('razorpayPaymentId').value = response.razorpay_payment_id;
                document.getElementById('paymentStatus').value = "Paid";
                
                paymentModal.style.display = 'flex';
                closeModalBtn.style.display = 'none';
                upiSection.style.display = 'none';
                cardSection.style.display = 'none';
                loaderSection.style.display = 'block';
                
                const spinner = document.getElementById('spinner');
                const successCheck = document.getElementById('successCheck');
                const loaderMsg = document.getElementById('loaderMessage');
                
                spinner.style.display = 'none';
                successCheck.style.display = 'flex';
                loaderMsg.textContent = 'Payment Successful! (ID: ' + response.razorpay_payment_id + ')';
                
                setTimeout(() => {
                    form.submit();
                }, 1200);
            },
            "modal": {
                "ondismiss": function() {
                    console.log("Razorpay checkout dismissed.");
                }
            }
        };

        if (typeof Razorpay !== 'undefined') {
            try {
                const rzp = new Razorpay(rzpOptions);
                rzp.on('payment.failed', function(resp) {
                    alert("Payment Failed: " + (resp.error ? resp.error.description : "Transaction declined"));
                });
                rzp.open();
            } catch(err) {
                console.error("Razorpay open error:", err);
                fallbackToSimulatedPay();
            }
        } else {
            fallbackToSimulatedPay();
        }
    }

    function fallbackToSimulatedPay() {
        modalTitle.textContent = '📲 Online Payment (Simulation)';
        upiSection.style.display = 'block';
        cardSection.style.display = 'none';
        startUPITimer();
        paymentModal.style.display = 'flex';
    }

    function startPaymentProcessing() {
        document.getElementById('razorpayPaymentId').value = "pay_sim_" + Date.now();
        document.getElementById('paymentStatus').value = "Paid";
        isSimulating = false;
        closeModalBtn.style.display = 'none';
        upiSection.style.display = 'none';
        cardSection.style.display = 'none';
        loaderSection.style.display = 'block';
        
        const spinner = document.getElementById('spinner');
        const successCheck = document.getElementById('successCheck');
        const loaderMsg = document.getElementById('loaderMessage');
        
        spinner.style.display = 'block';
        successCheck.style.display = 'none';
        loaderMsg.textContent = 'Connecting to payment gateway...';

        setTimeout(() => {
            loaderMsg.textContent = 'Authorizing transaction with bank...';
            setTimeout(() => {
                spinner.style.display = 'none';
                successCheck.style.display = 'flex';
                loaderMsg.textContent = 'Payment Successful!';
                
                setTimeout(() => {
                    // Submit form programmatically
                    form.submit();
                }, 1500);
            }, 1800);
        }, 1500);
    }
});
</script>

</body>

</html>
