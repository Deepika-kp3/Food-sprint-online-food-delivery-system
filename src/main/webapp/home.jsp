<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ page import="java.util.List"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.Menu"%>
<%@ page import="com.tap.DaoImpl.MenuDaoImpl"%>
<%@ page import="com.tap.Model.User"%>

<%
User loggedInUser = (User) session.getAttribute("user");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Food Sprint</title>

<style>

:root{
  --primary:#e23744;
  --primary-dark:#c62839;
  --accent:#ff9800;
  --accent-2:#ffd54f;
  --success:#16a34a;
  --dark:#1a1a1a;
}

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI',Arial,sans-serif;
}

html{ scroll-behavior:smooth; }

body{
background:#f5f5f5;
color:#333;
overflow-x:hidden;
}

/* ---------- HEADER ---------- */
header{
position:sticky;
top:0;
background:rgba(226,55,68,0.85);
backdrop-filter:blur(12px);
-webkit-backdrop-filter:blur(12px);
padding:16px 60px;
display:flex;
justify-content:space-between;
align-items:center;
z-index:1000;
box-shadow:0 4px 20px rgba(0,0,0,.15);
transition:padding .3s ease, background .3s ease;
}

header.scrolled{
padding:10px 60px;
background:rgba(198,40,57,0.92);
}

.logo{
font-size:30px;
font-weight:bold;
color:white;
display:flex;
align-items:center;
gap:8px;
animation:popIn .6s ease;
}

.logo span{
display:inline-block;
animation:sway 3s ease-in-out infinite;
}

@keyframes sway{
0%,100%{ transform:rotate(-8deg); }
50%{ transform:rotate(8deg); }
}

nav a{
position:relative;
color:white;
text-decoration:none;
margin-left:25px;
font-weight:bold;
padding-bottom:4px;
transition:color .25s ease;
}

nav a::after{
content:'';
position:absolute;
left:0;
bottom:0;
width:0%;
height:2px;
background:var(--accent-2);
transition:width .3s ease;
}

nav a:hover{
color:#ffd54f;
}

nav a:hover::after{
width:100%;
}

.cart-link{
position:relative;
}

.cart-badge{
position:absolute;
top:-8px;
right:-14px;
background:var(--accent-2);
color:#333;
font-size:11px;
font-weight:bold;
padding:2px 6px;
border-radius:50%;
animation:pulse 1.8s infinite;
}

/* ---------- HERO ---------- */
.hero{
    position:relative;
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
    color:white;
    text-align:center;
}
.hero-video{
    position:absolute;
    top:0;
    left:0;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;
}

.hero-overlay{
    position:absolute;
    inset:0;
    background:rgba(0,0,0,.45);
    z-index:-1;
}

.hero-content{
    position:relative;
    z-index:2;
}
}

.hero .floaties{
position:absolute;
inset:0;
pointer-events:none;
font-size:40px;
opacity:.55;
}

.hero .floaties span{
position:absolute;
animation:floatUpDown 6s ease-in-out infinite;
}

@keyframes floatUpDown{
0%,100%{ transform:translateY(0) rotate(0deg); }
50%{ transform:translateY(-30px) rotate(12deg); }
}

.hero-content{
position:relative;
z-index:2;
animation:fadeInUp 1s ease both;
}

.hero h1{
font-size:56px;
margin-bottom:18px;
text-shadow:0 4px 20px rgba(0,0,0,.4);
}

.hero .highlight{
color:var(--accent-2);
}

.hero p{
font-size:20px;
width:100%;
max-width:640px;
margin:0 auto 28px;
opacity:.95;
}

.search{
display:flex;
width:100%;
max-width:600px;
margin:0 auto;
box-shadow:0 10px 30px rgba(0,0,0,.35);
border-radius:30px;
transition:transform .3s ease;
}

.search:focus-within{
transform:scale(1.03);
}

.search input{
flex:1;
padding:16px 22px;
border:none;
border-radius:30px 0 0 30px;
font-size:16px;
outline:none;
}

.search button{
padding:16px 34px;
background:var(--accent);
color:white;
border:none;
border-radius:0 30px 30px 0;
cursor:pointer;
font-weight:bold;
transition:background .25s ease, transform .15s ease;
}

.search button:hover{
background:#e68900;
}

.search button:active{
transform:scale(.96);
}

.scroll-cue{
position:absolute;
bottom:26px;
left:50%;
transform:translateX(-50%);
color:white;
font-size:28px;
opacity:.8;
animation:bounce 2s infinite;
z-index:2;
}

@keyframes bounce{
0%,20%,50%,80%,100%{ transform:translate(-50%,0); }
40%{ transform:translate(-50%,-12px); }
60%{ transform:translate(-50%,-6px); }
}

/* ---------- GENERIC SECTION ---------- */
.section{
padding:70px 8%;
}

.section h1{
text-align:center;
margin-bottom:12px;
font-size:38px;
}

.section .subtitle{
text-align:center;
color:#777;
margin-bottom:45px;
font-size:16px;
}

.reveal{
opacity:0;
transform:translateY(40px);
transition:opacity .7s ease, transform .7s ease;
}

.reveal.visible{
opacity:1;
transform:translateY(0);
}

/* ---------- DARK BACKGROUND WRAPPER (CATEGORIES + OFFERS) ---------- */
.dark-food-section{
position:relative;
background:
radial-gradient(circle at 15% 20%, rgba(226,55,68,.20), transparent 40%),
radial-gradient(circle at 85% 15%, rgba(255,152,0,.16), transparent 38%),
radial-gradient(circle at 50% 90%, rgba(226,55,68,.14), transparent 45%),
repeating-linear-gradient(45deg, rgba(255,255,255,.025) 0px, rgba(255,255,255,.025) 2px, transparent 2px, transparent 14px),
linear-gradient(160deg, #14100f 0%, #1c1414 45%, #221515 100%);
color:#fff;
overflow:hidden;
}

.dark-food-section::before{
content:'';
position:absolute;
inset:0;
background-image:
radial-gradient(circle, rgba(255,255,255,.06) 1.5px, transparent 1.5px);
background-size:34px 34px;
opacity:.5;
pointer-events:none;
z-index:0;
}

.dark-food-section > section{
position:relative;
z-index:1;
}

.dark-food-section h1{
color:#fff;
}

.dark-food-section .subtitle{
color:#cfcfcf;
}


}

/* ---------- OFFERS SLIDER ---------- */
.offers-wrap{
overflow:hidden;
position:relative;
}

.offers-track{
display:flex;
gap:24px;
width:max-content;
animation:scrollOffers 22s linear infinite;
}

.offers-wrap:hover .offers-track{
animation-play-state:paused;
}

@keyframes scrollOffers{
0%{ transform:translateX(0); }
100%{ transform:translateX(-50%); }
}

.offer-card{
min-width:300px;
background:linear-gradient(135deg,var(--primary),var(--primary-dark));
color:white;
border-radius:16px;
padding:26px;
box-shadow:0 8px 22px rgba(226,55,68,.3);
}

.offer-card h3{
font-size:22px;
margin-bottom:8px;
}

.offer-card p{
opacity:.9;
font-size:14px;
}

.offer-card .code{
display:inline-block;
margin-top:14px;
background:rgba(255,255,255,.2);
padding:6px 14px;
border-radius:20px;
font-weight:bold;
letter-spacing:1px;
}

.restaurants-section{
    background:
        linear-gradient(rgba(0,0,0,0.55), rgba(0,0,0,0.55)),
        url("images/dark-food-delivery.jpg");
    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
    background-attachment:fixed;
}
}


/* floating food icons drifting upward across the section */
.food-bg{
position:absolute;
inset:0;
z-index:0;
overflow:hidden;
pointer-events:none;
}

.food-bg span{
position:absolute;
bottom:-60px;
font-size:34px;
opacity:0;
animation:floatUp linear infinite;
}

@keyframes floatUp{
0%{
transform:translateY(0) rotate(0deg);
opacity:0;
}
8%{
opacity:.35;
}
90%{
opacity:.3;
}
100%{
transform:translateY(-620px) rotate(25deg);
opacity:0;
}
}

/* delivery scooter riding across the bottom of the section */
.delivery-track{
position:absolute;
bottom:24px;
left:0;
width:100%;
height:40px;
z-index:0;
overflow:hidden;
pointer-events:none;
}

.delivery-track .scooter{
position:absolute;
left:-10%;
font-size:34px;
animation:driveAcross 9s linear infinite;
opacity:.5;
}

@keyframes driveAcross{
0%{ left:-10%; transform:scaleX(1); }
49%{ transform:scaleX(1); }
50%{ left:110%; transform:scaleX(-1); }
99%{ transform:scaleX(-1); }
100%{ left:-10%; transform:scaleX(1); }
}

.restaurants-section h1,
.restaurants-section .subtitle,
.restaurants-section .filter-bar,
.restaurants-section .no-results,
.restaurants-section .cards{
    position:relative;
    z-index:2;
}

.restaurants-section h1{
    color:#fff;
}

.restaurants-section .subtitle{
    color:#f1f1f1;
    opacity:1;
}
}

/* ---------- FILTER BAR ---------- */
.filter-bar{
display:flex;
flex-direction:column;
gap:16px;
background:#16181d;
backdrop-filter:blur(10px);
-webkit-backdrop-filter:blur(10px);
border:1px solid #2b2d34;
border-radius:20px;
padding:20px 22px;
margin-bottom:36px;
box-shadow:0 8px 24px rgba(0,0,0,.08);
}

.filter-group{
display:flex;
align-items:center;
gap:14px;
flex-wrap:wrap;
}

.filter-group-label{
font-size:12px;
font-weight:700;
text-transform:uppercase;
letter-spacing:.6px;
color:#ddd;
min-width:64px;
flex-shrink:0;
}

.filter-chips{
display:flex;
flex-wrap:wrap;
gap:10px;
overflow-x:auto;
padding-bottom:2px;
}

.chip{
border:1.5px solid rgba(226,55,68,.3);
background:#24262d;
color:#fff;
padding:8px 18px;
border-radius:30px;
font-size:14px;
font-weight:600;
cursor:pointer;
transition:all .25s ease;
white-space:nowrap;
}

.chip:hover{
background:rgba(226,55,68,.08);
transform:translateY(-2px);
}

.chip.active{
background:#ff4d5a;
color:#fff;
border-color:#ff4d5a;
box-shadow:0 6px 14px rgba(226,55,68,.35);
}

.filter-divider{
height:1px;
background:rgba(0,0,0,.08);
margin:2px 0;
}

.filter-controls{
display:flex;
align-items:center;
gap:20px;
flex-wrap:wrap;
justify-content:space-between;
}

.toggle-switch{
display:flex;
align-items:center;
gap:10px;
cursor:pointer;
user-select:none;
font-size:14px;
font-weight:600;
color:#fff;
}

.toggle-switch input{
display:none;
}

.toggle-slider{
position:relative;
width:42px;
height:24px;
background:#ccc;
border-radius:30px;
transition:background .25s ease;
flex-shrink:0;
}

.toggle-slider::before{
content:'';
position:absolute;
top:3px;
left:3px;
width:18px;
height:18px;
background:white;
border-radius:50%;
transition:transform .25s ease;
box-shadow:0 2px 4px rgba(0,0,0,.2);
}

.toggle-switch input:checked + .toggle-slider{
background:var(--success);
}

.toggle-switch input:checked + .toggle-slider::before{
transform:translateX(18px);
}

.sort-select{
padding:9px 16px;
border-radius:30px;
border:1.5px solid rgba(226,55,68,.3);
background:#24262d;
color:#fff;
font-weight:600;
font-size:14px;
cursor:pointer;
outline:none;
transition:border-color .25s ease;
}

.sort-select:hover{
border-color:var(--primary);
}

.no-results{
display:none;
text-align:center;
font-size:18px;
color:#777;
padding:40px 0;
}

.no-results.show{
display:block;
animation:fadeInUp .4s ease both;
}

.card.filtered-out{
display:none;
}

.price-dish-row{
display:flex;
gap:16px;
margin:10px 0;
flex-wrap:wrap;
}

.price-tag,
.dish-tag{
display:inline-flex;
align-items:center;
gap:5px;
font-size:13px;
font-weight:600;
color:#555;
background:#f5f5f5;
padding:5px 12px;
border-radius:20px;
}

/* ---------- CARDS (RESTAURANTS) ---------- */


.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(330px,1fr));
    gap:28px;
}

.card{
    background:#16181d;
    border-radius:20px;
    overflow:hidden;
    color:#fff;
    transition:.35s;
    border:1px solid #2b2d34;
}

.card:hover{
    transform:translateY(-10px);
    box-shadow:0 20px 40px rgba(255,77,90,.25);
}

.img-wrap{
    position:relative;
    height:230px;
    overflow:hidden;
}

.img-wrap img{
    width:100%;
    height:100%;
    object-fit:cover;
    transition:.4s;
}

.card:hover img{
    transform:scale(1.08);
}

.delivery-badge{
    position:absolute;
    left:15px;
    top:15px;
    background:#111;
    color:#fff;
    padding:7px 12px;
    border-radius:20px;
    font-size:13px;
}

.rating-badge{
    position:absolute;
    right:15px;
    top:15px;
    background:#16a34a;
    color:#fff;
    padding:7px 12px;
    border-radius:20px;
    font-size:13px;
}

.wishlist-btn{
    position:absolute;
    right:15px;
    bottom:15px;
    width:42px;
    height:42px;
    border-radius:50%;
    border:none;
    background:rgba(0,0,0,.55);
    color:#fff;
    cursor:pointer;
    font-size:18px;
}

.content{
    padding:22px;
}

.content h2{
    margin-bottom:12px;
    font-size:24px;
}

.cuisine,
.location{
    color:#bbb;
    margin:8px 0;
}

.bottom-row{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin:18px 0;
}


}

.open{
    color:#22c55e;
    font-weight:bold;
}

.closed{
    color:#ef4444;
    font-weight:bold;
}

.btn{
    display:block;
    width:100%;
    text-align:center;
    padding:14px;
    background:#ff4d5a;
    color:#fff;
    text-decoration:none;
    border-radius:12px;
    font-weight:700;
    transition:.3s;
}

.btn:hover{
    background:#ff3245;
}


/* ---------- WHY CHOOSE US ---------- */
.why-grid{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
gap:30px;
}

.why-card{
text-align:center;
padding:30px 18px;
}

.why-card .icon-circle{
width:80px;
height:80px;
border-radius:50%;
background:linear-gradient(135deg,var(--primary),var(--accent));
color:white;
font-size:34px;
display:flex;
align-items:center;
justify-content:center;
margin:0 auto 18px;
transition:transform .35s ease;
}

.why-card:hover .icon-circle{
transform:rotate(360deg) scale(1.1);
}

.why-card h3{
margin-bottom:8px;
}

.why-card p{
color:#777;
font-size:14px;
}

/* ---------- STATS ---------- */
.stats{
background:linear-gradient(135deg,var(--primary),var(--primary-dark));
color:white;
padding:60px 8%;
display:grid;
grid-template-columns:repeat(auto-fit,minmax(180px,1fr));
gap:30px;
text-align:center;
}

.stat h2{
font-size:44px;
margin-bottom:6px;
}

.stat p{
opacity:.9;
letter-spacing:.5px;
}

/* ---------- NEWSLETTER ---------- */
.newsletter{
background:var(--dark);
color:white;
text-align:center;
padding:60px 8%;
}

.newsletter h2{
font-size:32px;
margin-bottom:10px;
}

.newsletter p{
color:#bbb;
margin-bottom:26px;
}

.newsletter-form{
display:flex;
max-width:480px;
margin:0 auto;
}

.newsletter-form input{
flex:1;
padding:14px 18px;
border:none;
border-radius:30px 0 0 30px;
outline:none;
}

.newsletter-form button{
padding:14px 26px;
border:none;
background:var(--primary);
color:white;
border-radius:0 30px 30px 0;
cursor:pointer;
font-weight:bold;
transition:background .25s ease;
}

.newsletter-form button:hover{
background:var(--primary-dark);
}

/* ---------- FOOTER ---------- */
footer{
background:#111;
color:white;
padding:50px 8% 24px;
}

.footer-grid{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
gap:30px;
margin-bottom:30px;
}

.footer-grid h3{
margin-bottom:14px;
color:var(--accent-2);
}

.footer-grid p, .footer-grid a{
color:#aaa;
text-decoration:none;
display:block;
margin-bottom:8px;
font-size:14px;
transition:color .2s ease;
}

.footer-grid a:hover{
color:white;
}

.socials{
display:flex;
gap:12px;
margin-top:10px;
}

.socials a{
width:38px;
height:38px;
border-radius:50%;
background:#222;
display:flex;
align-items:center;
justify-content:center;
color:white;
transition:background .25s ease, transform .25s ease;
}

.socials a:hover{
background:var(--primary);
transform:translateY(-4px);
}

.footer-bottom{
text-align:center;
padding-top:20px;
border-top:1px solid #2a2a2a;
color:#777;
font-size:13px;
}

/* ---------- BACK TO TOP ---------- */
#backToTop{
position:fixed;
bottom:28px;
right:28px;
width:48px;
height:48px;
border-radius:50%;
background:var(--primary);
color:white;
border:none;
font-size:20px;
cursor:pointer;
box-shadow:0 6px 18px rgba(0,0,0,.3);
opacity:0;
pointer-events:none;
transform:translateY(20px);
transition:opacity .3s ease, transform .3s ease, background .25s ease;
z-index:900;
}

#backToTop.show{
opacity:1;
pointer-events:auto;
transform:translateY(0);
}

#backToTop:hover{
background:var(--primary-dark);
}

/* ---------- KEYFRAMES ---------- */
@keyframes fadeInUp{
from{ opacity:0; transform:translateY(30px); }
to{ opacity:1; transform:translateY(0); }
}

@keyframes popIn{
from{ opacity:0; transform:scale(.7); }
to{ opacity:1; transform:scale(1); }
}

@keyframes pulse{
0%,100%{ transform:scale(1); }
50%{ transform:scale(1.15); }
}

@media (max-width:768px){
header{ padding:14px 20px; }
header.scrolled{ padding:10px 20px; }
nav a{ margin-left:14px; font-size:13px; }
.hero h1{ font-size:34px; }
.hero p{ font-size:16px; }
.hero{ background-attachment:scroll; }
.section{ padding:50px 5%; }
}

/* ---------- USER PROFILE DROPDOWN ---------- */
.user-profile-menu {
  position: relative;
  display: inline-block;
  margin-left: 25px;
  vertical-align: middle;
}

.profile-trigger {
  display: flex;
  align-items: center;
  gap: 8px;
  color: white;
  font-weight: bold;
  cursor: pointer;
  padding: 6px 12px;
  border-radius: 20px;
  background: rgba(255, 255, 255, 0.1);
  border: 1px solid rgba(255, 255, 255, 0.15);
  transition: all 0.3s ease;
  user-select: none;
}

.profile-trigger:hover {
  background: rgba(255, 255, 255, 0.2);
  box-shadow: 0 0 10px rgba(255, 213, 79, 0.2);
}

.user-avatar {
  font-size: 16px;
  background: var(--accent-2);
  color: #333;
  width: 26px;
  height: 26px;
  display: flex;
  align-items: center;
  justify-content: center;
  border-radius: 50%;
}

.dropdown-chevron {
  font-size: 10px;
  opacity: 0.8;
  transition: transform 0.3s ease;
}

.user-profile-menu.open .dropdown-chevron {
  transform: rotate(180deg);
}

/* ---------- USER PROFILE DRAWER ---------- */
.profile-drawer-overlay {
  position: fixed;
  inset: 0;
  background: rgba(0, 0, 0, 0.6);
  backdrop-filter: blur(4px);
  -webkit-backdrop-filter: blur(4px);
  z-index: 10000;
  display: none;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.profile-drawer-overlay.show {
  display: block;
  opacity: 1;
}

.profile-drawer {
  position: fixed;
  top: 0;
  right: -360px; /* Hidden by default */
  width: 360px;
  height: 100vh;
  background: rgba(22, 18, 18, 0.96);
  backdrop-filter: blur(16px);
  -webkit-backdrop-filter: blur(16px);
  border-left: 1px solid rgba(255, 255, 255, 0.1);
  box-shadow: -10px 0 35px rgba(0, 0, 0, 0.6);
  z-index: 10001;
  transition: right 0.4s cubic-bezier(0.16, 1, 0.3, 1);
  padding: 50px 30px;
  display: flex;
  flex-direction: column;
  color: white;
}

.profile-drawer.open {
  right: 0;
}

.close-drawer-btn {
  position: absolute;
  top: 25px;
  left: 30px;
  background: transparent;
  border: none;
  font-size: 22px;
  color: #aaa;
  cursor: pointer;
  outline: none;
  transition: color 0.2s ease;
}

.close-drawer-btn:hover {
  color: white;
}

.drawer-user-info {
  text-align: center;
  margin-top: 30px;
  margin-bottom: 40px;
}

.drawer-avatar {
  width: 90px;
  height: 90px;
  background: linear-gradient(135deg, var(--primary), var(--accent));
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 38px;
  font-weight: bold;
  color: white;
  margin: 0 auto 15px;
  box-shadow: 0 10px 25px rgba(226, 55, 68, 0.4);
}

.drawer-name {
  font-size: 22px;
  font-weight: 700;
  color: white;
  margin-bottom: 6px;
}

.drawer-role {
  display: inline-block;
  background: rgba(255, 213, 79, 0.15);
  color: var(--accent-2);
  font-size: 11px;
  font-weight: bold;
  padding: 3px 12px;
  border-radius: 12px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.drawer-details {
  border-top: 1px solid rgba(255, 255, 255, 0.08);
  padding-top: 30px;
  display: flex;
  flex-direction: column;
  gap: 24px;
  flex-grow: 1;
}

.drawer-detail-item {
  display: flex;
  align-items: flex-start;
  gap: 15px;
}

.detail-icon {
  font-size: 22px;
  margin-top: 2px;
}

.detail-label {
  font-size: 11px;
  color: #888;
  font-weight: bold;
  text-transform: uppercase;
  margin-bottom: 2px;
}

.detail-value {
  font-size: 14px;
  color: #eee;
  font-weight: 500;
  line-height: 20px;
}

.drawer-actions {
  display: flex;
  flex-direction: column;
  gap: 14px;
  margin-top: auto;
}

.drawer-btn {
  display: flex;
  align-items: center;
  justify-content: center;
  text-decoration: none;
  background: rgba(255, 255, 255, 0.05);
  border: 1.5px solid rgba(255, 255, 255, 0.1);
  color: white !important;
  font-weight: 600;
  font-size: 14px;
  padding: 13px;
  border-radius: 12px;
  transition: all 0.3s ease;
}

.drawer-btn:hover {
  background: rgba(255, 255, 255, 0.1);
  border-color: rgba(255, 255, 255, 0.2);
  transform: translateY(-2px);
}

.logout-btn {
  background: rgba(255, 82, 82, 0.1);
  border-color: rgba(255, 82, 82, 0.2);
  color: #ff5252 !important;
}

.logout-btn:hover {
  background: rgba(255, 82, 82, 0.2);
  border-color: rgba(255, 82, 82, 0.3);
}

@keyframes popInModal {
  0% { transform: scale(0.85); opacity: 0; }
  100% { transform: scale(1); opacity: 1; }
}
</style>

</head>

<body>

<header id="siteHeader">

<div class="logo"><span>🍽</span> Food Sprint</div>

<nav>

<% if (loggedInUser != null) { %>
  <a href="home">Home</a>
  <a href="home#restaurantCards">Restaurants</a>

  <a class="cart-link" href="cart.jsp">Cart</a>
  <a href="wishlist">My Wishlist</a>
  <% if ("ADMIN".equals(loggedInUser.getRole()) || "SUPER_ADMIN".equals(loggedInUser.getRole())) { %>
    <a href="<%= "SUPER_ADMIN".equals(loggedInUser.getRole()) ? "superAdmin.jsp" : "adminDashboard.jsp" %>" style="color: var(--accent); font-weight: bold;">🛠 Admin Dashboard</a>
  <% } %>
  <div class="user-profile-menu">
    <div class="profile-trigger" id="profileTrigger" onclick="toggleProfileDrawer(event)">
      <span class="user-avatar">👤</span>
      <span class="user-name-display"><%=loggedInUser.getName()%></span>
      <span class="dropdown-chevron">▼</span>
    </div>
  </div>
<% } else { %>
  <a href="home">Home</a>
  <a href="home#restaurantCards">Restaurants</a>
  <a href="login.html">Login</a>
  <a href="register.html">SignUp</a>

  <a class="cart-link" href="cart.jsp">Cart</a>
<% } %>

</nav>

<% if (loggedInUser != null) { %>
  <!-- Inline Profile Drawer Script -->
  <script>
    function toggleProfileDrawer(e) {

      if (e) e.stopPropagation();
      const drawer = document.getElementById('profileDrawer');
      const overlay = document.getElementById('profileDrawerOverlay');
      if (drawer && overlay) {

        drawer.classList.add('open');
        overlay.classList.add('show');
      } else {

      }
    }
    function closeProfileDrawer(e) {
      if (e) e.stopPropagation();
      const drawer = document.getElementById('profileDrawer');
      const overlay = document.getElementById('profileDrawerOverlay');
      if (drawer && overlay) {
        drawer.classList.remove('open');
        overlay.classList.remove('show');
      }
    }
  </script>

  <!-- Profile Drawer Overlay -->
  <div id="profileDrawerOverlay" class="profile-drawer-overlay" onclick="closeProfileDrawer(event)"></div>

  <!-- Profile Drawer -->
  <div id="profileDrawer" class="profile-drawer" onclick="event.stopPropagation()">
      <!-- Close Button -->
      <button type="button" id="closeDrawerBtn" class="close-drawer-btn" aria-label="Close Profile" onclick="closeProfileDrawer(event)">✕</button>
      
      <!-- Drawer Header -->
      <div class="drawer-user-info">
          <div class="drawer-avatar">
              <%=loggedInUser.getName().substring(0, 1).toUpperCase()%>
          </div>
          <h2 class="drawer-name"><%=loggedInUser.getName()%></h2>
          <span class="drawer-role"><%=loggedInUser.getRole()%></span>
      </div>
      
      <!-- Drawer Body Info -->
      <div class="drawer-details">
          <div class="drawer-detail-item">
              <span class="detail-icon">📧</span>
              <div>
                  <div class="detail-label">Email Address</div>
                  <div class="detail-value"><%=loggedInUser.getEmail()%></div>
              </div>
          </div>
          
          <div class="drawer-detail-item">
              <span class="detail-icon">📍</span>
              <div>
                  <div class="detail-label">Saved Delivery Address</div>
                  <div class="detail-value"><%=loggedInUser.getAddress() != null && !loggedInUser.getAddress().trim().isEmpty() ? loggedInUser.getAddress() : "No address saved yet."%></div>
              </div>
          </div>

          <div class="drawer-detail-item">
              <span class="detail-icon">📅</span>
              <div>
                  <div class="detail-label">Member Since</div>
                  <div class="detail-value">Active Member</div>
              </div>
          </div>
      </div>
      
      <!-- Drawer Action Links -->
      <div class="drawer-actions">
          <% if ("ADMIN".equals(loggedInUser.getRole()) || "SUPER_ADMIN".equals(loggedInUser.getRole())) { %>
              <a href="<%= "SUPER_ADMIN".equals(loggedInUser.getRole()) ? "superAdmin.jsp" : "adminDashboard.jsp" %>" class="drawer-btn" style="background: rgba(255, 152, 0, 0.1); border-color: rgba(255, 152, 0, 0.3); color: #ff9800 !important;">🛠 Admin Dashboard</a>
          <% } %>
          <a href="editUser?id=<%=loggedInUser.getUserId()%>" class="drawer-btn">👤 Edit Profile Details</a>
          
<% if (!"ADMIN".equals(loggedInUser.getRole()) && !"SUPER_ADMIN".equals(loggedInUser.getRole())) { %>
          <a href="myOrders" class="drawer-btn">📦 My Order History</a>
          <% } %>
          <a href="logout" class="drawer-btn logout-btn">🚪 Logout Account</a>
      </div>
  </div>

  <!-- Welcome Back Popup Modal -->
  <div id="welcomeModal" style="display: none; position: fixed; inset: 0; background: rgba(0,0,0,0.65); backdrop-filter: blur(5px); z-index: 10000; justify-content: center; align-items: center; padding: 20px;">
      <div style="background: white; border-radius: 16px; padding: 30px; max-width: 400px; width: 100%; text-align: center; box-shadow: 0 10px 30px rgba(0,0,0,0.3); position: relative; animation: popInModal 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);">
          <div style="width: 60px; height: 60px; background: #ffebee; color: #e23744; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-size: 30px; margin: 0 auto 15px; border: 2px solid #e23744;">🍕</div>
          <h3 style="color: #e23744; font-size: 20px; font-weight: bold; margin-bottom: 10px;">Welcome Back!</h3>
          <p style="color: #333; font-size: 15px; line-height: 22px; margin-bottom: 22px; font-weight: 500;">Hello, <span style="font-weight: 700; color: #ff5722;"><%=loggedInUser.getName()%></span>!<br>Ready to order some delicious food today?</p>
          <button type="button" onclick="document.getElementById('welcomeModal').style.display='none'" style="background: #e23744; color: white; border: none; padding: 10px 24px; border-radius: 8px; font-weight: bold; cursor: pointer; font-size: 15px; width: 100%; outline: none; transition: background 0.2s ease;">Let's Eat!</button>
      </div>
  </div>
<% } %>

</header>



<section class="hero">

    <video class="hero-video" autoplay muted loop playsinline>
        <source src="videos/food.mp4" type="video/mp4">
        Your browser does not support the video tag.
    </video>

    <div class="hero-overlay"></div>

    <div class="floaties">
    <span style="top:15%;left:8%;">🍕</span>
    <span style="top:65%;left:15%;">🍔</span>
    <span style="top:25%;left:85%;">🍟</span>
    <span style="top:70%;left:80%;">🍣</span>
    <span style="top:45%;left:50%;">🥗</span>
</div>

<div class="hero-content">

    <h1>
        Happiness <span class="highlight">Delivered</span><br>
        To Your Doorstep ❤️
    </h1>

    

<p>Explore top-rated restaurants and enjoy delicious food with lightning-fast delivery.</p>

<div class="search">
<input type="text" placeholder="Search Restaurants...">
<button>Search</button>
</div>

</div>

<div class="scroll-cue">⌄</div>

</section>

<div class="dark-food-section">



<!-- ================= OFFERS ================= -->
<section class="section reveal" style="padding-top:0;">

<h1>Today's Hot Offers</h1>
<p class="subtitle">Grab these deals before they're gone.</p>

<div class="offers-wrap">
<div class="offers-track">

<div class="offer-card"><h3>50% OFF</h3><p>On your first order above ₹299</p><span class="code">WELCOME50</span></div>
<div class="offer-card"><h3>Free Delivery</h3><p>On orders above ₹499, all week long</p><span class="code">FREESHIP</span></div>
<div class="offer-card"><h3>Buy 1 Get 1</h3><p>On selected pizzas, every weekend</p><span class="code">BOGO2X</span></div>
<div class="offer-card"><h3>Flat ₹100 OFF</h3><p>Valid on orders above ₹599</p><span class="code">SAVE100</span></div>

<!-- duplicate set for seamless loop -->
<div class="offer-card"><h3>50% OFF</h3><p>On your first order above ₹299</p><span class="code">WELCOME50</span></div>
<div class="offer-card"><h3>Free Delivery</h3><p>On orders above ₹499, all week long</p><span class="code">FREESHIP</span></div>
<div class="offer-card"><h3>Buy 1 Get 1</h3><p>On selected pizzas, every weekend</p><span class="code">BOGO2X</span></div>
<div class="offer-card"><h3>Flat ₹100 OFF</h3><p>Valid on orders above ₹599</p><span class="code">SAVE100</span></div>

</div>
</div>

</section>

</div>

<!-- ================= RESTAURANTS (DYNAMIC) ================= -->
<section class="section reveal restaurants-section">

<div class="food-bg">
<span style="left:6%;animation-duration:11s;animation-delay:0s;">🍕</span>
<span style="left:16%;animation-duration:14s;animation-delay:2s;">🍔</span>
<span style="left:28%;animation-duration:12s;animation-delay:4s;">🍟</span>
<span style="left:40%;animation-duration:16s;animation-delay:1s;">🍣</span>
<span style="left:52%;animation-duration:13s;animation-delay:3s;">🥗</span>
<span style="left:64%;animation-duration:15s;animation-delay:5s;">🍜</span>
<span style="left:76%;animation-duration:12s;animation-delay:2.5s;">🌮</span>
<span style="left:88%;animation-duration:14s;animation-delay:0.5s;">🍰</span>
<span style="left:22%;animation-duration:17s;animation-delay:6s;">☕</span>
<span style="left:82%;animation-duration:13s;animation-delay:6.5s;">🥤</span>
</div>

<div class="delivery-track">
<span class="scooter">🛵</span>
</div>

<h1>Discover the Best Restaurants Near You</h1>
<p class="subtitle">Handpicked favorites, loved by thousands of customers.</p>

<div class="filter-bar" id="filterBar">

<div class="filter-group">
<span class="filter-group-label">Cuisine</span>
<div class="filter-chips" id="cuisineChips">
<button class="chip active" data-filter-cuisine="all">All</button>
</div>
</div>

<div class="filter-divider"></div>

<div class="filter-group">
<span class="filter-group-label">Price</span>
<div class="filter-chips" id="priceChips">
<button class="chip active" data-filter-price="all">All</button>
<button class="chip" data-filter-price="low">₹ Under 200</button>
<button class="chip" data-filter-price="mid">₹₹ 200–400</button>
<button class="chip" data-filter-price="high">₹₹₹ 400+</button>
</div>
</div>


<div class="filter-divider"></div>

<div class="filter-controls">

<label class="toggle-switch">
<input type="checkbox" id="activeOnlyToggle">
<span class="toggle-slider"></span>
<span class="toggle-label">Active only</span>
</label>

<select id="sortSelect" class="sort-select">
<option value="recommended">Sort: Recommended</option>
<option value="rating-desc">Rating: High to Low</option>
<option value="delivery-asc">Delivery: Fastest First</option>
<option value="price-asc">Price: Low to High</option>
<option value="price-desc">Price: High to Low</option>
<option value="name-asc">Name: A to Z</option>
</select>

</div>

</div>

<p class="no-results" id="noResults">😕 No restaurants match your filters. Try adjusting them!</p>

<div class="cards" id="restaurantCards">

<%

List<Restaurant> allRestaurants =
(List<Restaurant>)request.getAttribute("allRestaurants");

if (allRestaurants == null) {
    try {
        com.tap.DaoImpl.RestaurantDaoImpl fallbackDao = new com.tap.DaoImpl.RestaurantDaoImpl();
        allRestaurants = fallbackDao.getAllRestaurants();
    } catch (Exception e) {
        e.printStackTrace();
    }
}


if(allRestaurants!=null && !allRestaurants.isEmpty()){

    MenuDaoImpl menuDao = new MenuDaoImpl();

    int delayIndex = 0;
    for(Restaurant restaurant : allRestaurants){
        delayIndex++;
%>

<div class="card"
     data-cuisine="<%=restaurant.getCuisineType()%>"
     data-rating="<%=restaurant.getRating()%>"
     data-delivery="<%=restaurant.getDeliveryTime()%>"
     data-status="<%=restaurant.isActive()%>"
     data-name="<%=restaurant.getName()%>">

    <div class="img-wrap">

        <img src="images/<%=restaurant.getImagePath()%>"
             alt="<%=restaurant.getName()%>">

        <div class="delivery-badge">
            ⏱ <%=restaurant.getDeliveryTime()%> mins
        </div>

        <div class="rating-badge">
            ⭐ <%=restaurant.getRating()%>
        </div>

        <button class="wishlist-btn">❤</button>

    </div>

    <div class="content">

        <h2><%=restaurant.getName()%></h2>

        <p class="cuisine">
            🍽 <%=restaurant.getCuisineType()%>
        </p>

        <p class="location">
            📍 <%=restaurant.getAddress()%>
        </p>

        <div class="bottom-row">

           

            <span class="status <%= restaurant.isActive() ? "open" : "closed" %>">
                <%= restaurant.isActive() ? "OPEN" : "CLOSED" %>
            </span>

        </div>

        <a class="btn"
           href="menu?restaurantId=<%=restaurant.getRestaurantId()%>">
            View Restaurant →
        </a>

    </div>

</div>

<%
    }   // end for
}else{
%>

<h2 style="text-align:center;color:red;grid-column:1/-1;">

No Restaurants Found

</h2>

<%

}

%>

</div>

</section>

<!-- ================= WHY CHOOSE US ================= -->
<section class="section reveal">

<h1>Why Choose Food Sprint</h1>
<p class="subtitle">We make sure every order is fast, fresh, and hassle-free.</p>

<div class="why-grid">

<div class="why-card">
<div class="icon-circle">⚡</div>
<h3>Lightning Fast</h3>
<p>Average delivery time under 30 minutes across the city.</p>
</div>

<div class="why-card">
<div class="icon-circle">🔒</div>
<h3>Secure Payments</h3>
<p>100% safe transactions with multiple payment options.</p>
</div>

<div class="why-card">
<div class="icon-circle">🌟</div>
<h3>Top Rated</h3>
<p>Only the best restaurants with verified customer reviews.</p>
</div>

<div class="why-card">
<div class="icon-circle">📦</div>
<h3>Live Tracking</h3>
<p>Track your order in real time, right to your doorstep.</p>
</div>

</div>

</section>

<!-- ================= STATS ================= -->
<section class="stats reveal">

<div class="stat"><h2 data-count="500">0</h2><p>RESTAURANTS PARTNERED</p></div>
<div class="stat"><h2 data-count="120000">0</h2><p>ORDERS DELIVERED</p></div>
<div class="stat"><h2 data-count="50">0</h2><p>CITIES COVERED</p></div>
<div class="stat"><h2 data-count="98">0</h2><p>CUSTOMER SATISFACTION %</p></div>

</section>

<!-- ================= NEWSLETTER ================= -->
<section class="newsletter reveal">

<h2>Get Exclusive Offers In Your Inbox</h2>
<p>Subscribe to our newsletter and never miss a deal.</p>

<div class="newsletter-form">
<input type="email" placeholder="Enter your email address">
<button>Subscribe</button>
</div>

</section>

<footer>

<div class="footer-grid">

<div>
<h3>🍽 Food Sprint</h3>
<p>Fresh Food • Fast Delivery • Happy Customers</p>
<div class="socials">
<a href="#">f</a>
<a href="#">𝕏</a>
<a href="#">in</a>
<a href="#">◎</a>
</div>
</div>

<div>
<h3>Quick Links</h3>
<a href="home">Home</a>
<a href="home">Restaurants</a>
<a href="cart.jsp">Cart</a>
<a href="login.html">Login</a>
</div>

<div>
<h3>Support</h3>
<a href="#">Help Center</a>
<a href="#">Terms of Service</a>
<a href="#">Privacy Policy</a>
</div>

<div>
<h3>Contact Us</h3>
<p>Email : support@foodsprint.com</p>
<p>Phone : +91 9876543210</p>
</div>

</div>

<div class="footer-bottom">
© 2026 Food Sprint. All Rights Reserved.
</div>

</footer>

<button id="backToTop" aria-label="Back to top">↑</button>

<script>

// Sticky header shrink effect
const header = document.getElementById('siteHeader');
const backToTop = document.getElementById('backToTop');

window.addEventListener('scroll', function(){
  if(window.scrollY > 60){
    header.classList.add('scrolled');
  } else {
    header.classList.remove('scrolled');
  }

  if(window.scrollY > 500){
    backToTop.classList.add('show');
  } else {
    backToTop.classList.remove('show');
  }
});

backToTop.addEventListener('click', function(){
  window.scrollTo({ top:0, behavior:'smooth' });
});

// Scroll reveal animation using Intersection Observer
const revealEls = document.querySelectorAll('.reveal');

const revealObserver = new IntersectionObserver(function(entries){
  entries.forEach(function(entry){
    if(entry.isIntersecting){
      entry.target.classList.add('visible');
      revealObserver.unobserve(entry.target);
    }
  });
}, { threshold:0.12 });

revealEls.forEach(function(el){ revealObserver.observe(el); });

// Animated stat counters
const statEls = document.querySelectorAll('.stat h2');
let countersStarted = false;

function animateCounters(){
  statEls.forEach(function(el){
    const target = parseInt(el.getAttribute('data-count'), 10);
    let current = 0;
    const step = Math.max(1, Math.ceil(target / 80));
    const timer = setInterval(function(){
      current += step;
      if(current >= target){
        current = target;
        clearInterval(timer);
      }
      el.textContent = current.toLocaleString();
    }, 20);
  });
}

const statsSection = document.querySelector('.stats');
if(statsSection){
  const statsObserver = new IntersectionObserver(function(entries){
    entries.forEach(function(entry){
      if(entry.isIntersecting && !countersStarted){
        countersStarted = true;
        animateCounters();
        statsObserver.unobserve(entry.target);
      }
    });
  }, { threshold:0.3 });
  statsObserver.observe(statsSection);
}

// ---------- RESTAURANT FILTER / SORT ----------
(function(){

  const cardsWrap = document.getElementById('restaurantCards');
  if(!cardsWrap) return;

  const cards = Array.from(cardsWrap.querySelectorAll('.card'));
  const cuisineChipsWrap = document.getElementById('cuisineChips');
  const priceChipsWrap = document.getElementById('priceChips');
  const activeToggle = document.getElementById('activeOnlyToggle');
  const sortSelect = document.getElementById('sortSelect');
  const noResults = document.getElementById('noResults');

  let currentCuisine = 'all';
  let currentPrice = 'all';
  let currentKeyword = null;

  // ---- Demo/derived data helpers ----
  function hashCode(str){
    let hash = 0;
    for(let i = 0; i < str.length; i++){
      hash = (hash << 5) - hash + str.charCodeAt(i);
      hash |= 0;
    }
    return Math.abs(hash);
  }

  function derivePrice(name, rating){
    const h = hashCode(name);
    // range roughly 150 - 650, nudged slightly by rating
    const base = 150 + (h % 450);
    return Math.round((base + (parseFloat(rating || 0) * 10)) / 10) * 10;
  }

  function priceTier(price){
    if(price < 200) return 'low';
    if(price <= 400) return 'mid';
    return 'high';
  }

  // Compute + attach derived/actual data to every card
  cards.forEach(function(card){
    const name = card.getAttribute('data-name') || '';
    const cuisine = card.getAttribute('data-cuisine') || '';
    const rating = card.getAttribute('data-rating') || '0';
    const menuItems = card.getAttribute('data-menu-items') || '';

    const price = derivePrice(name, rating);

    card.setAttribute('data-price', price);
    card.setAttribute('data-price-tier', priceTier(price));

    const priceTagEl = card.querySelector('[data-price-tag]');
    const dishTagEl = card.querySelector('[data-dish-tag]');
    if(priceTagEl) priceTagEl.textContent = '💰 ₹' + price + ' for two';
    
    if(dishTagEl){
      if(menuItems){
        const itemsArr = menuItems.split(',');
        const displayItems = itemsArr.slice(0, 3).join(', ');
        dishTagEl.textContent = '🍴 ' + displayItems;
      } else {
        dishTagEl.textContent = '🍴 Chef Special';
      }
    }
  });

  // Build cuisine chips dynamically from rendered cards
  const cuisines = Array.from(new Set(cards.map(function(c){
    return c.getAttribute('data-cuisine');
  }).filter(Boolean))).sort();

  cuisines.forEach(function(cuisine){
    const btn = document.createElement('button');
    btn.className = 'chip';
    btn.setAttribute('data-filter-cuisine', cuisine);
    btn.textContent = cuisine;
    cuisineChipsWrap.appendChild(btn);
  });

  function applyFilters(){
    const activeOnly = activeToggle.checked;
    let visibleCount = 0;

    cards.forEach(function(card){
      const cuisine = card.getAttribute('data-cuisine');
      const status = card.getAttribute('data-status');
      const priceTierVal = card.getAttribute('data-price-tier');
      const name = card.getAttribute('data-name') || '';

      const cuisineMatch = (currentCuisine === 'all') || (cuisine === currentCuisine);
      const statusMatch = !activeOnly || status === 'true';
      const priceMatch = (currentPrice === 'all') || (priceTierVal === currentPrice);

      let keywordMatch = true;
      if(currentKeyword){
        const menuItems = (card.getAttribute('data-menu-items') || '').toLowerCase();
        const haystack = (cuisine + ' ' + menuItems + ' ' + name).toLowerCase();
        keywordMatch = currentKeyword.some(function(k){ return haystack.indexOf(k) !== -1; });
      }

      if(cuisineMatch && statusMatch && priceMatch && keywordMatch){
        card.classList.remove('filtered-out');
        visibleCount++;
      } else {
        card.classList.add('filtered-out');
      }
    });

    noResults.classList.toggle('show', visibleCount === 0);
  }

  function applySort(){
    const mode = sortSelect.value;
    const sorted = cards.slice();

    if(mode === 'rating-desc'){
      sorted.sort(function(a,b){
        return parseFloat(b.getAttribute('data-rating')) - parseFloat(a.getAttribute('data-rating'));
      });
    } else if(mode === 'delivery-asc'){
      sorted.sort(function(a,b){
        return parseInt(a.getAttribute('data-delivery'),10) - parseInt(b.getAttribute('data-delivery'),10);
      });
    } else if(mode === 'price-asc'){
      sorted.sort(function(a,b){
        return parseInt(a.getAttribute('data-price'),10) - parseInt(b.getAttribute('data-price'),10);
      });
    } else if(mode === 'price-desc'){
      sorted.sort(function(a,b){
        return parseInt(b.getAttribute('data-price'),10) - parseInt(a.getAttribute('data-price'),10);
      });
    } else if(mode === 'name-asc'){
      sorted.sort(function(a,b){
        return a.getAttribute('data-name').localeCompare(b.getAttribute('data-name'));
      });
    } else {
      sorted.sort(function(a,b){
        return cards.indexOf(a) - cards.indexOf(b);
      });
    }

    sorted.forEach(function(card){ cardsWrap.appendChild(card); });
  }

  cuisineChipsWrap.addEventListener('click', function(e){
    const btn = e.target.closest('.chip');
    if(!btn) return;

    cuisineChipsWrap.querySelectorAll('.chip').forEach(function(c){ c.classList.remove('active'); });
    btn.classList.add('active');
    currentCuisine = btn.getAttribute('data-filter-cuisine');
    applyFilters();
  });

  priceChipsWrap.addEventListener('click', function(e){
    const btn = e.target.closest('.chip');
    if(!btn) return;

    priceChipsWrap.querySelectorAll('.chip').forEach(function(c){ c.classList.remove('active'); });
    btn.classList.add('active');
    currentPrice = btn.getAttribute('data-filter-price');
    applyFilters();
  });

  activeToggle.addEventListener('change', applyFilters);
  sortSelect.addEventListener('change', applySort);

  // ---- "Order By Category" tiles (Dynamic) ----
  const availableCategories = [
    { name: 'Pizza', icon: '🍕', keywords: ['pizza'] },
    { name: 'Burgers', icon: '🍔', keywords: ['burger', 'sandwich', 'fries', 'fast food'] },
    { name: 'Healthy', icon: '🥗', keywords: ['healthy', 'salad', 'soup'] },
    { name: 'Desserts', icon: '🍰', keywords: ['dessert', 'cake', 'ice cream', 'sweet', 'brownie'] },
    { name: 'Beverages', icon: '☕', keywords: ['beverage', 'coffee', 'tea', 'drink', 'juice', 'shake'] },
    { name: 'Mexican', icon: '🌮', keywords: ['mexican', 'taco', 'burrito', 'quesadilla'] },
    { name: 'Biryani', icon: '🍛', keywords: ['biryani', 'pulao'] }
  ];

  const categoryTilesWrap = document.getElementById('categoryTiles');
  if(categoryTilesWrap){
    categoryTilesWrap.innerHTML = '';
    availableCategories.forEach(function(cat){
      const hasMatch = cards.some(function(card){
        const name = (card.getAttribute('data-name') || '').toLowerCase();
        const cuisine = (card.getAttribute('data-cuisine') || '').toLowerCase();
        const menuItems = (card.getAttribute('data-menu-items') || '').toLowerCase();
        const haystack = cuisine + ' ' + menuItems + ' ' + name;
        return cat.keywords.some(function(kw){ return haystack.indexOf(kw) !== -1; });
      });

      if(hasMatch){
        const div = document.createElement('div');
        div.className = 'category';
        div.setAttribute('data-keywords', cat.keywords.join(','));
        div.innerHTML = '<span class="icon">' + cat.icon + '</span><p>' + cat.name + '</p>';
        categoryTilesWrap.appendChild(div);
      }
    });
  }

  function resetChipGroup(wrap, allSelector){
    wrap.querySelectorAll('.chip').forEach(function(c){ c.classList.remove('active'); });
    const allBtn = wrap.querySelector(allSelector);
    if(allBtn) allBtn.classList.add('active');
  }

  if(categoryTilesWrap){
    categoryTilesWrap.addEventListener('click', function(e){
      const tile = e.target.closest('.category');
      if(!tile) return;

      const categoryTiles = Array.from(categoryTilesWrap.querySelectorAll('.category'));
      const isAlreadyActive = tile.classList.contains('active-category');

      categoryTiles.forEach(function(t){ t.classList.remove('active-category'); });

      if(isAlreadyActive){
        currentKeyword = null;
      } else {
        tile.classList.add('active-category');
        const keywords = (tile.getAttribute('data-keywords') || '').split(',').map(function(k){ return k.trim(); }).filter(Boolean);
        currentKeyword = keywords.length ? keywords : null;
      }

      currentCuisine = 'all';
      currentPrice = 'all';
      resetChipGroup(cuisineChipsWrap, '[data-filter-cuisine="all"]');
      resetChipGroup(priceChipsWrap, '[data-filter-price="all"]');

      applyFilters();

      const filterBar = document.getElementById('filterBar');
      if(filterBar){
        filterBar.scrollIntoView({ behavior: 'smooth', block: 'start' });
      }
    });
  }

  applyFilters();

})()

// ---- User Profile Drawer sliding logic is handled inline on elements ----

// ---- Welcome Modal Trigger ----
<%
Boolean loginSuccess = (Boolean) session.getAttribute("loginSuccess");
if (loginSuccess != null && loginSuccess) {
    session.removeAttribute("loginSuccess");
%>
(function(){
    const welcomeModal = document.getElementById('welcomeModal');
    if(welcomeModal) {
        welcomeModal.style.display = 'flex';
    }
})();
<%
}
%>

</script>

</body>

</html>
