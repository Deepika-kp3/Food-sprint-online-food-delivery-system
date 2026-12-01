<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Restaurant</title>
<style>
*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Segoe UI', sans-serif;
}

body{
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
background: linear-gradient(135deg, #ff9966, #ff5e62, #ffb347);
background-size: 400% 400%;
animation: gradientShift 12s ease infinite;
overflow:hidden;
position:relative;
}

/* Animated gradient background */
@keyframes gradientShift{
0%{background-position:0% 50%;}
50%{background-position:100% 50%;}
100%{background-position:0% 50%;}
}

/* Floating food emoji background layer */
.food-bg{
position:fixed;
top:0;
left:0;
width:100%;
height:100%;
overflow:hidden;
z-index:0;
pointer-events:none;
}

.food-icon{
position:absolute;
font-size:40px;
opacity:0.25;
animation: floatUp linear infinite;
filter: drop-shadow(0 4px 6px rgba(0,0,0,0.15));
}

@keyframes floatUp{
0%{
transform: translateY(110vh) rotate(0deg);
opacity:0;
}
10%{
opacity:0.3;
}
90%{
opacity:0.3;
}
100%{
transform: translateY(-20vh) rotate(360deg);
opacity:0;
}
}

/* Container card */
.container{
width:550px;
background:rgba(255,255,255,0.95);
backdrop-filter: blur(6px);
padding:30px;
border-radius:20px;
box-shadow:0 10px 35px rgba(0,0,0,.25);
position:relative;
z-index:1;
animation: popIn 0.6s ease;
}

@keyframes popIn{
0%{
transform: scale(0.9) translateY(20px);
opacity:0;
}
100%{
transform: scale(1) translateY(0);
opacity:1;
}
}

h2{
text-align:center;
margin-bottom:20px;
color:#ff6b35;
font-size:28px;
letter-spacing:0.5px;
}

h2::after{
content:" 🍔🍕🍜";
font-size:20px;
}

input, select{
width:100%;
padding:12px;
margin:10px 0;
border:1px solid #ddd;
border-radius:10px;
transition: all 0.25s ease;
font-size:15px;
outline:none;
}

input:focus, select:focus{
border-color:#ff6b35;
box-shadow:0 0 0 3px rgba(255,107,53,0.2);
transform: translateY(-2px);
}

select{
background:white;
cursor:pointer;
}

button{
width:100%;
padding:14px;
margin-top:10px;
background: linear-gradient(135deg, #ff6b35, #ff4500);
color:white;
border:none;
border-radius:10px;
font-size:17px;
font-weight:600;
cursor:pointer;
transition: transform 0.2s ease, box-shadow 0.2s ease;
box-shadow:0 4px 15px rgba(255,107,53,0.4);
}

button:hover{
background: linear-gradient(135deg, #ff4500, #e63900);
transform: translateY(-2px);
box-shadow:0 6px 20px rgba(255,69,0,0.5);
}

button:active{
transform: translateY(0);
}
</style>
</head>
<body>

<!-- Floating food icons background -->
<div class="food-bg">
<span class="food-icon" style="left:5%; animation-duration:14s; animation-delay:0s;">🍕</span>
<span class="food-icon" style="left:15%; animation-duration:18s; animation-delay:2s;">🍔</span>
<span class="food-icon" style="left:25%; animation-duration:16s; animation-delay:4s;">🍟</span>
<span class="food-icon" style="left:35%; animation-duration:20s; animation-delay:1s;">🍣</span>
<span class="food-icon" style="left:45%; animation-duration:15s; animation-delay:3s;">🌮</span>
<span class="food-icon" style="left:55%; animation-duration:19s; animation-delay:5s;">🍜</span>
<span class="food-icon" style="left:65%; animation-duration:17s; animation-delay:2.5s;">🍩</span>
<span class="food-icon" style="left:75%; animation-duration:13s; animation-delay:0.5s;">🥗</span>
<span class="food-icon" style="left:85%; animation-duration:21s; animation-delay:3.5s;">🍦</span>
<span class="food-icon" style="left:95%; animation-duration:16s; animation-delay:1.5s;">🥤</span>
<span class="food-icon" style="left:10%; animation-duration:22s; animation-delay:6s;">🍰</span>
<span class="food-icon" style="left:90%; animation-duration:18s; animation-delay:7s;">🍱</span>
</div>

<div class="container">
<h2>Add Restaurant</h2>
<form action="addRestaurant" method="post">
<input
type="text"
name="name"
placeholder="Restaurant Name"
required>
<input
type="text"
name="cuisineType"
placeholder="Cuisine Type"
required>
<input
type="number"
name="deliveryTime"
placeholder="Delivery Time (minutes)"
required>
<input
type="text"
name="address"
placeholder="Address"
required>
<input
type="number"
step="0.1"
name="rating"
placeholder="Rating"
required>
<select name="active">
<option value="true">
Active
</option>
<option value="false">
Inactive
</option>
</select>
<input
type="text"
name="imagePath"
placeholder="Image Path"
required>
<button>
Add Restaurant
</button>
</form>
</div>

</body>
</html>
