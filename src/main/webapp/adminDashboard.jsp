<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.Model.User"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%@ page import="com.tap.Model.Menu"%>
<%@ page import="com.tap.DaoImpl.UserDaoImpl"%>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl"%>
<%@ page import="com.tap.DaoImpl.MenuDaoImpl"%>
<%
User user = (User) session.getAttribute("user");
String role = (String) session.getAttribute("role");

if (user == null || (!"ADMIN".equalsIgnoreCase(role) && !"SUPER_ADMIN".equalsIgnoreCase(role))) {
    response.sendRedirect("login.html");
    return;
}

String adminName = (user != null && user.getName() != null) ? user.getName() : "Admin";

// Fetch Live Database Stats
RestaurantDaoImpl restaurantDao = new RestaurantDaoImpl();
UserDaoImpl userDao = new UserDaoImpl();
MenuDaoImpl menuDao = new MenuDaoImpl();

int totalRestaurants = 0;
List<Restaurant> restList = null;
try {
    restList = restaurantDao.getAllRestaurants();
    if (restList != null) totalRestaurants = restList.size();
} catch (Exception e) {}

int totalUsers = 0;
try {
    List<User> userList = userDao.getAllUsers();
    if (userList != null) totalUsers = userList.size();
} catch (Exception e) {}

int totalMenus = 0;
try {
    List<Menu> menuList = menuDao.getAllMenus();
    if (menuList != null) totalMenus = menuList.size();
} catch (Exception e) {}
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Food Sprint | Admin Dashboard</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css">

<style>
*{
  margin:0;
  padding:0;
  box-sizing:border-box;
  font-family:'Poppins', sans-serif;
}

body{
  background:#0f172a;
  color:#f8fafc;
  min-height:100vh;
}

/* Sidebar */
.sidebar{
  position:fixed;
  left:0;
  top:0;
  width:260px;
  height:100vh;
  background:#1e293b;
  border-right:1px solid rgba(255,255,255,0.08);
  padding:30px 0;
  display:flex;
  flex-direction:column;
  z-index:100;
}

.logo{
  text-align:center;
  font-size:24px;
  font-weight:700;
  color:#ff6b35;
  margin-bottom:35px;
  padding:0 20px;
  display:flex;
  align-items:center;
  justify-content:center;
  gap:10px;
}

.sidebar ul{
  list-style:none;
  flex:1;
}

.sidebar a{
  display:flex;
  align-items:center;
  gap:14px;
  padding:14px 28px;
  color:#94a3b8;
  text-decoration:none;
  font-size:14px;
  font-weight:500;
  transition:all 0.25s ease;
}

.sidebar a:hover, .sidebar .active a{
  background:rgba(255,107,53,0.12);
  color:#ff6b35;
  border-left:4px solid #ff6b35;
}

/* Main Content */
.main{
  margin-left:260px;
  padding:35px 45px;
}

.topbar{
  display:flex;
  justify-content:space-between;
  align-items:center;
  background:#1e293b;
  padding:20px 30px;
  border-radius:16px;
  border:1px solid rgba(255,255,255,0.08);
  margin-bottom:30px;
}

.topbar h2{
  font-size:24px;
  font-weight:600;
  color:#f8fafc;
}

.user-badge{
  display:flex;
  align-items:center;
  gap:10px;
  background:rgba(255,255,255,0.05);
  padding:8px 16px;
  border-radius:30px;
  font-size:14px;
}

/* Stat Cards */
.cards{
  display:grid;
  grid-template-columns:repeat(auto-fit, minmax(220px, 1fr));
  gap:22px;
  margin-bottom:35px;
}

.card{
  background:#1e293b;
  padding:24px;
  border-radius:16px;
  border:1px solid rgba(255,255,255,0.08);
  box-shadow:0 10px 25px rgba(0,0,0,0.2);
  position:relative;
  overflow:hidden;
  transition:transform 0.25s ease;
}

.card:hover{
  transform:translateY(-4px);
}

.card .icon-box{
  width:48px;
  height:48px;
  border-radius:12px;
  display:flex;
  align-items:center;
  justify-content:center;
  font-size:22px;
  margin-bottom:15px;
}

.card.restaurants .icon-box{ background:rgba(255,107,53,0.15); color:#ff6b35; }
.card.menus .icon-box{ background:rgba(245,158,11,0.15); color:#f59e0b; }
.card.users .icon-box{ background:rgba(59,130,246,0.15); color:#3b82f6; }
.card.analytics .icon-box{ background:rgba(16,185,129,0.15); color:#10b981; }

.card h3{
  font-size:13px;
  color:#94a3b8;
  font-weight:500;
  text-transform:uppercase;
  letter-spacing:0.5px;
}

.card h2{
  font-size:30px;
  font-weight:700;
  color:#f8fafc;
  margin:6px 0;
}

.card p{
  font-size:12px;
  color:#64748b;
}

/* Quick Actions */
.quick-box{
  background:#1e293b;
  padding:26px 30px;
  border-radius:16px;
  border:1px solid rgba(255,255,255,0.08);
  margin-bottom:35px;
}

.quick-box h3{
  font-size:18px;
  margin-bottom:18px;
  color:#f8fafc;
}

.action-buttons{
  display:flex;
  flex-wrap:wrap;
  gap:12px;
}

.action-btn{
  display:inline-flex;
  align-items:center;
  gap:8px;
  padding:12px 20px;
  border-radius:10px;
  background:#ff6b35;
  color:white;
  text-decoration:none;
  font-size:13px;
  font-weight:600;
  transition:all 0.2s ease;
}

.action-btn:hover{
  background:#e65a28;
  transform:translateY(-2px);
}

.action-btn.secondary{
  background:rgba(255,255,255,0.07);
  color:#e2e8f0;
}

.action-btn.secondary:hover{
  background:rgba(255,255,255,0.14);
}

/* Table */
.table-box{
  background:#1e293b;
  padding:26px 30px;
  border-radius:16px;
  border:1px solid rgba(255,255,255,0.08);
}

.table-header{
  display:flex;
  justify-content:space-between;
  align-items:center;
  margin-bottom:20px;
}

.table-header h3{
  font-size:18px;
  color:#f8fafc;
}

.table-header a{
  color:#ff6b35;
  font-size:13px;
  text-decoration:none;
}

table{
  width:100%;
  border-collapse:collapse;
  font-size:13px;
}

th{
  text-align:left;
  padding:12px 16px;
  background:#0f172a;
  color:#94a3b8;
  font-weight:600;
}

td{
  padding:14px 16px;
  border-bottom:1px solid rgba(255,255,255,0.05);
  color:#cbd5e1;
}

tr:hover td{
  background:rgba(255,255,255,0.02);
}

.btn-manage{
  color:#ff6b35;
  text-decoration:none;
  font-weight:600;
  margin-right:12px;
  display:inline-flex;
  align-items:center;
  gap:4px;
}

.btn-manage:hover{
  text-decoration:underline;
}

.btn-edit{
  color:#38bdf8;
  text-decoration:none;
  font-weight:600;
  display:inline-flex;
  align-items:center;
  gap:4px;
}

.btn-edit:hover{
  text-decoration:underline;
}

.footer{
  text-align:center;
  padding:30px 0;
  color:#64748b;
  font-size:13px;
}
</style>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
  <div class="logo">
    <i class="fa-solid fa-burger"></i> Food Sprint
  </div>
  <ul>
    <li class="active"><a href="adminDashboard.jsp"><i class="fa-solid fa-chart-pie"></i> Dashboard</a></li>
    <li><a href="restaurantList"><i class="fa-solid fa-utensils"></i> Restaurants</a></li>
    <li><a href="menuList"><i class="fa-solid fa-pizza-slice"></i> Menus</a></li>
    <li><a href="viewUsers"><i class="fa-solid fa-users"></i> Users</a></li>
    <li><a href="reports.jsp"><i class="fa-solid fa-chart-line"></i> Analytics</a></li>
    <li><a href="home"><i class="fa-solid fa-house"></i> Customer View</a></li>
    <li><a href="logout"><i class="fa-solid fa-arrow-right-from-bracket"></i> Logout</a></li>
  </ul>
</div>

<!-- Main Section -->
<div class="main">
  <div class="topbar">
    <div>
      <h2>Admin Control Panel</h2>
      <p style="font-size:13px;color:#94a3b8;margin-top:4px;">Manage restaurants, menus, and users</p>
    </div>
    <div class="user-badge">
      <i class="fa-solid fa-user-shield" style="color:#ff6b35;"></i>
      <span>Welcome, <b><%=adminName%></b> (<%=role%>)</span>
    </div>
  </div>

  <!-- Live Stats -->
  <div class="cards">
    <div class="card restaurants">
      <div class="icon-box"><i class="fa-solid fa-utensils"></i></div>
      <h3>Total Restaurants</h3>
      <h2><%=totalRestaurants%></h2>
      <p>Active culinary partners</p>
    </div>

    <div class="card menus">
      <div class="icon-box"><i class="fa-solid fa-burger"></i></div>
      <h3>Total Menu Items</h3>
      <h2><%=totalMenus%></h2>
      <p>Dishes across restaurants</p>
    </div>

    <div class="card users">
      <div class="icon-box"><i class="fa-solid fa-users"></i></div>
      <h3>Total Users</h3>
      <h2><%=totalUsers%></h2>
      <p>Registered customer base</p>
    </div>

    <div class="card analytics">
      <div class="icon-box"><i class="fa-solid fa-chart-line"></i></div>
      <h3>System Status</h3>
      <h2>Active</h2>
      <p>All services operational</p>
    </div>
  </div>

  <!-- Quick Actions -->
  <div class="quick-box">
    <h3>⚡ Quick Management Actions</h3>
    <div class="action-buttons">
      <a href="addRestaurant.jsp" class="action-btn"><i class="fa-solid fa-plus"></i> Add Restaurant</a>
      <a href="restaurantList" class="action-btn secondary"><i class="fa-solid fa-list"></i> View Restaurants</a>
      <a href="addMenu.jsp" class="action-btn"><i class="fa-solid fa-plus"></i> Add Menu Item</a>
      <a href="menuList" class="action-btn secondary"><i class="fa-solid fa-burger"></i> Manage Menus</a>
      <a href="viewUsers" class="action-btn secondary"><i class="fa-solid fa-user-gear"></i> Manage Users</a>
      <a href="reports.jsp" class="action-btn secondary"><i class="fa-solid fa-chart-column"></i> Analytics Reports</a>
    </div>
  </div>

  <!-- Active Restaurants Overview -->
  <div class="table-box">
    <div class="table-header">
      <h3>🍽 Active Restaurants Overview</h3>
      <a href="restaurantList">Manage All Restaurants &rarr;</a>
    </div>
    <table>
      <thead>
        <tr>
          <th>Restaurant ID</th>
          <th>Restaurant Name</th>
          <th>Cuisine Type</th>
          <th>Delivery Time</th>
          <th>Rating</th>
          <th>Actions</th>
        </tr>
      </thead>
      <tbody>
        <%
        if (restList != null && !restList.isEmpty()) {
            int displayCount = Math.min(restList.size(), 8);
            for (int i = 0; i < displayCount; i++) {
                Restaurant r = restList.get(i);
        %>
          <tr>
            <td><b>#<%=r.getRestaurantId()%></b></td>
            <td><b><%=r.getName()%></b></td>
            <td><%=r.getCuisineType()%></td>
            <td><%=r.getDeliveryTime()%> mins</td>
            <td>⭐ <%=r.getRating()%></td>
            <td>
              <a href="menuList" class="btn-manage"><i class="fa-solid fa-utensils"></i> Menus</a>
              <a href="editRestaurant?restaurantId=<%=r.getRestaurantId()%>" class="btn-edit"><i class="fa-solid fa-pen-to-square"></i> Edit</a>
            </td>
          </tr>
        <%
            }
        } else {
        %>
          <tr>
            <td colspan="6" style="text-align:center;padding:25px;color:#94a3b8;">No restaurants registered yet.</td>
          </tr>
        <%
        }
        %>
      </tbody>
    </table>
  </div>

  <div class="footer">
    &copy; 2026 Food Sprint Admin Portal • All Rights Reserved
  </div>
</div>

</body>
</html>
