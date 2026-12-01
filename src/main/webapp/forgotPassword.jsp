<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Food Sprint | Forgot Password</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>
:root{
  --primary:#ff4a5a;
  --primary-dark:#e23744;
  --white:#fff;
  --glass:rgba(18,18,18,.72);
}

*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:'Poppins',sans-serif;
}

body{
  display:flex;
  justify-content:center;
  align-items:center;
  min-height:100vh;
  overflow:hidden;
  background:#000;
}

.video-bg{
  position:fixed;
  top:0;
  left:0;
  width:100%;
  height:100%;
  object-fit:cover;
  z-index:-2;
}

.overlay{
  position:fixed;
  top:0;
  left:0;
  width:100%;
  height:100%;
  background:rgba(0,0,0,.65);
  z-index:-1;
}

.container{
  width:440px;
  max-width:92vw;
  padding:40px;
  border-radius:24px;
  background:rgba(20,20,20,.85);
  backdrop-filter:blur(18px);
  border:2px solid rgba(255,74,90,.45);
  box-shadow:0 0 30px rgba(255,74,90,.35), 0 15px 45px rgba(0,0,0,.55);
  animation:popup .7s ease;
  position:relative;
}

@keyframes popup{
  0%{ opacity:0; transform:translateY(30px); }
  100%{ opacity:1; transform:translateY(0); }
}

.logo{
  width:80px;
  height:80px;
  border-radius:50%;
  margin:0 auto 15px;
  display:flex;
  justify-content:center;
  align-items:center;
  background:linear-gradient(135deg,#ff4a5a,#ff7043);
  color:#fff;
  font-size:36px;
}

h2{
  text-align:center;
  color:#fff;
  font-size:28px;
  margin-bottom:6px;
  font-weight:700;
}

.subtitle{
  text-align:center;
  color:#bbb;
  font-size:13px;
  margin-bottom:24px;
}

.alert{
  padding:12px 16px;
  border-radius:10px;
  font-size:13px;
  margin-bottom:20px;
  display:flex;
  align-items:center;
  gap:10px;
}

.alert-danger{
  background:rgba(239,68,68,0.18);
  border:1px solid rgba(239,68,68,0.45);
  color:#fca5a5;
}

.input-group{
  margin-bottom:20px;
  position:relative;
}

label{
  display:block;
  color:#eee;
  margin-bottom:8px;
  font-weight:500;
  font-size:13px;
}

.input-wrapper{
  position:relative;
  display:flex;
  align-items:center;
}

.input-wrapper i.prefix-icon{
  position:absolute;
  left:15px;
  color:#888;
  font-size:15px;
}

input{
  width:100%;
  padding:14px 45px 14px 42px;
  border:none;
  outline:none;
  border-radius:12px;
  background:#2b2b2b;
  color:#fff;
  font-size:14px;
  transition:.3s;
}

input:focus{
  background:#343434;
  box-shadow:0 0 12px rgba(255,74,90,.35);
}

.eye-icon{
  position:absolute;
  right:15px;
  color:#888;
  cursor:pointer;
  transition:.2s;
}

.eye-icon:hover{
  color:#ff4a5a;
}

button{
  width:100%;
  padding:14px;
  border:none;
  border-radius:12px;
  background:linear-gradient(90deg,#ff4a5a,#ff7043);
  color:#fff;
  font-size:16px;
  font-weight:600;
  cursor:pointer;
  transition:.3s;
  box-shadow:0 10px 20px rgba(255,74,90,.35);
  margin-top:5px;
}

button:hover{
  transform:translateY(-3px);
  box-shadow:0 15px 30px rgba(255,74,90,.45);
}

.back-link{
  margin-top:24px;
  text-align:center;
  color:#ddd;
  font-size:13px;
}

.back-link a{
  color:#ff6b7c;
  text-decoration:none;
  font-weight:600;
  transition:.2s;
}

.back-link a:hover{
  text-decoration:underline;
  color:#fff;
}
</style>
</head>
<body>

<video autoplay muted loop playsinline class="video-bg">
  <source src="videos/login.mp4" type="video/mp4">
</video>
<div class="overlay"></div>

<div class="container">
  <div class="logo">🔐</div>
  <h2>Reset Password</h2>
  <p class="subtitle">Enter your registered email and choose a new password</p>

  <%
  String error = request.getParameter("error");
  if ("notfound".equalsIgnoreCase(error)) {
  %>
    <div class="alert alert-danger">
      <i class="fa-solid fa-triangle-exclamation"></i>
      <span>No account found with this email address.</span>
    </div>
  <%
  } else if ("mismatch".equalsIgnoreCase(error)) {
  %>
    <div class="alert alert-danger">
      <i class="fa-solid fa-triangle-exclamation"></i>
      <span>Passwords do not match. Please verify.</span>
    </div>
  <%
  } else if ("failed".equalsIgnoreCase(error)) {
  %>
    <div class="alert alert-danger">
      <i class="fa-solid fa-triangle-exclamation"></i>
      <span>Failed to update password. Please try again.</span>
    </div>
  <%
  }
  %>

  <form action="forgotPassword" method="post" id="resetForm" onsubmit="return validateForm()">
    <div class="input-group">
      <label>Registered Email</label>
      <div class="input-wrapper">
        <i class="fa-solid fa-envelope prefix-icon"></i>
        <input type="email" name="email" id="email" placeholder="e.g. user@gmail.com" required>
      </div>
    </div>

    <div class="input-group">
      <label>New Password</label>
      <div class="input-wrapper">
        <i class="fa-solid fa-lock prefix-icon"></i>
        <input type="password" name="password" id="password" placeholder="Enter new password" required minlength="4">
        <i class="fa-solid fa-eye eye-icon" onclick="togglePassword('password', this)"></i>
      </div>
    </div>

    <div class="input-group">
      <label>Confirm New Password</label>
      <div class="input-wrapper">
        <i class="fa-solid fa-lock prefix-icon"></i>
        <input type="password" name="confirmPassword" id="confirmPassword" placeholder="Confirm new password" required minlength="4">
        <i class="fa-solid fa-eye eye-icon" onclick="togglePassword('confirmPassword', this)"></i>
      </div>
    </div>

    <div id="clientError" class="alert alert-danger" style="display:none;">
      <i class="fa-solid fa-triangle-exclamation"></i>
      <span id="clientErrorText"></span>
    </div>

    <button type="submit">Update Password</button>

    <div class="back-link">
      Remembered your password? <a href="login.html">Back to Login</a>
    </div>
  </form>
</div>

<script>
function togglePassword(inputId, icon) {
  const input = document.getElementById(inputId);
  if (input.type === 'password') {
    input.type = 'text';
    icon.classList.remove('fa-eye');
    icon.classList.add('fa-eye-slash');
  } else {
    input.type = 'password';
    icon.classList.remove('fa-eye-slash');
    icon.classList.add('fa-eye');
  }
}

function validateForm() {
  const p1 = document.getElementById('password').value;
  const p2 = document.getElementById('confirmPassword').value;
  const errorBox = document.getElementById('clientError');
  const errorText = document.getElementById('clientErrorText');

  if (p1 !== p2) {
    errorText.textContent = "New passwords do not match!";
    errorBox.style.display = 'flex';
    return false;
  }
  errorBox.style.display = 'none';
  return true;
}
</script>
</body>
</html>
