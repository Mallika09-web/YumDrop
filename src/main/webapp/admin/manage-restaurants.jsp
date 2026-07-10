<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "restaurants";
    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Restaurants - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Restaurants</h1>
        <p class="page-sub">Add, edit, activate/deactivate, or remove restaurants</p>

        <div class="admin-card">
            <h3>Add Restaurant</h3>
            <form action="<%= ctx %>/admin/manage-restaurants" method="post">
                <input type="hidden" name="action" value="add">
                <div class="admin-form-grid">
                    <div class="form-group">
                        <label>Name</label>
                        <input type="text" name="name" required>
                    </div>
                    <div class="form-group">
                        <label>Cuisine Type</label>
                        <input type="text" name="cuisineType" required>
                    </div>
                    <div class="form-group">
                        <label>Delivery Time (mins)</label>
                        <input type="number" name="deliveryTime" required>
                    </div>
                    <div class="form-group">
                        <label>Address</label>
                        <input type="text" name="address" required>
                    </div>
                    <div class="form-group span-2">
                        <label>Image URL</label>
                        <input type="text" name="imageUrl" placeholder="https://...">
                    </div>
                </div>
                <button class="btn btn-primary" type="submit">Add Restaurant</button>
            </form>
        </div>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Cuisine</th>
                    <th>Rating</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
                <% if (restaurants != null) for (Restaurant r : restaurants) { %>
                <tr>
                    <td>#<%= r.getRestaurantId() %></td>
                    <td><%= r.getName() %></td>
                    <td><%= r.getCuisineType() %></td>
                    <td>&#9733; <%= r.getRating() %></td>
                    <td>
                        <span class="status-pill <%= r.isActive() ? "active" : "inactive" %>">
                            <%= r.isActive() ? "Active" : "Inactive" %>
                        </span>
                    </td>
                    <td class="action-cell">
                        <form action="<%= ctx %>/admin/manage-restaurants" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="toggleActive">
                            <input type="hidden" name="restaurantId" value="<%= r.getRestaurantId() %>">
                            <input type="hidden" name="active" value="<%= !r.isActive() %>">
                            <button class="btn-sm secondary" type="submit"><%= r.isActive() ? "Deactivate" : "Activate" %></button>
                        </form>
                        <form action="<%= ctx %>/admin/manage-restaurants" method="post" style="display:inline;" onsubmit="return confirm('Delete this restaurant?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="restaurantId" value="<%= r.getRestaurantId() %>">
                            <button class="btn-sm danger" type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</div>
</body>
</html>