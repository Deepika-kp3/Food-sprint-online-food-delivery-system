<%@ page language="java" contentType="text/html;charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.DaoImpl.RestaurantDaoImpl"%>
<%@ page import="com.tap.Model.Restaurant"%>
<%
RestaurantDaoImpl rDao = new RestaurantDaoImpl();
List<Restaurant> restaurants = rDao.getAllRestaurants();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Menu Item | Food Sprint</title>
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
  background: linear-gradient(135deg, #1f2937, #111827);
  padding: 40px 20px;
}

.container{
  background: rgba(30, 41, 59, 0.95);
  border: 1px solid rgba(255, 255, 255, 0.1);
  padding: 40px;
  border-radius: 16px;
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.5);
  width: 100%;
  max-width: 500px;
  color: white;
}

h2{
  text-align: center;
  color: #ff6b35;
  margin-bottom: 25px;
  font-size: 26px;
}

.form-group{
  margin-bottom: 18px;
}

label{
  display: block;
  font-size: 13px;
  color: #bbb;
  margin-bottom: 6px;
  font-weight: 500;
}

input, select, textarea{
  width: 100%;
  padding: 12px 14px;
  background: #0f172a;
  border: 1px solid #334155;
  border-radius: 8px;
  color: white;
  font-size: 14px;
  outline: none;
  transition: border 0.2s;
}

input:focus, select:focus, textarea:focus{
  border-color: #ff6b35;
}

textarea{
  resize: vertical;
  height: 80px;
}

.btn-submit{
  width: 100%;
  padding: 14px;
  background: #ff6b35;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  margin-top: 10px;
  transition: background 0.2s;
}

.btn-submit:hover{
  background: #e65a28;
}

.back-link{
  display: block;
  text-align: center;
  margin-top: 18px;
  color: #aaa;
  text-decoration: none;
  font-size: 14px;
}

.back-link:hover{
  color: #ff6b35;
}
</style>
</head>
<body>

<div class="container">
  <h2>🍕 Add New Menu Item</h2>
  <form action="addMenu" method="post">
    <div class="form-group">
      <label>Select Restaurant</label>
      <select name="restaurantId" required>
        <option value="">-- Choose Restaurant --</option>
        <%
        if (restaurants != null) {
            for (Restaurant r : restaurants) {
        %>
          <option value="<%=r.getRestaurantId()%>"><%=r.getName()%> (ID: <%=r.getRestaurantId()%>)</option>
        <%
            }
        }
        %>
      </select>
    </div>

    <div class="form-group">
      <label>Item Name</label>
      <input type="text" name="itemName" placeholder="e.g. Farmhouse Pizza" required>
    </div>

    <div class="form-group">
      <label>Description</label>
      <textarea name="description" placeholder="Short description of the item" required></textarea>
    </div>

    <div class="form-group">
      <label>Price (₹)</label>
      <input type="number" step="0.01" name="price" placeholder="e.g. 299.00" required>
    </div>

    <div class="form-group">
      <label>Image Filename</label>
      <input type="text" name="imagePath" placeholder="e.g. Pepperoni Pizza.jpeg" required>
    </div>

    <div class="form-group">
      <label>Availability</label>
      <select name="isAvailable">
        <option value="true" selected>Available (In Stock)</option>
        <option value="false">Unavailable (Out of Stock)</option>
      </select>
    </div>

    <button type="submit" class="btn-submit">Add to Menu</button>
    <a href="menuList" class="back-link">⬅ Back to Menu Management</a>
  </form>
</div>

</body>
</html>
