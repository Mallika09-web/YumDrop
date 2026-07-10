<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "menu";
    List<Menu> menuItems = (List<Menu>) request.getAttribute("menuItems");
    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Menu - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Menu Items</h1>
        <p class="page-sub">Add food items, update prices, toggle availability, or remove items</p>

        <div class="admin-card">
            <h3>Add Menu Item</h3>
            <form action="<%= ctx %>/admin/manage-menu" method="post">
                <input type="hidden" name="action" value="add">
                <div class="admin-form-grid">
                    <div class="form-group">
                        <label>Restaurant</label>
                        <select name="restaurantId" required>
                            <% if (restaurants != null) for (Restaurant r : restaurants) { %>
                            <option value="<%= r.getRestaurantId() %>"><%= r.getName() %></option>
                            <% } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Item Name</label>
                        <input type="text" name="itemName" required>
                    </div>
                    <div class="form-group">
                        <label>Price (&#8377;)</label>
                        <input type="number" step="0.01" name="price" required>
                    </div>
                    <div class="form-group">
                        <label>Category</label>
                        <input type="text" name="category" placeholder="Pizza, Biryani, Burgers..." required>
                    </div>
                    <div class="form-group span-2">
                        <label>Description</label>
                        <input type="text" name="description">
                    </div>
                    <div class="form-group span-2">
                        <label>Image URL</label>
                        <input type="text" name="imageUrl" placeholder="https://...">
                    </div>
                </div>
                <button class="btn btn-primary" type="submit">Add Item</button>
            </form>
        </div>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr>
                    <th>ID</th><th>Item</th><th>Restaurant</th><th>Category</th><th>Price</th><th>Status</th><th>Actions</th>
                </tr>
                <% if (menuItems != null) for (Menu m : menuItems) { %>
                <tr>
                    <td>#<%= m.getMenuId() %></td>
                    <td><%= m.getItemName() %></td>
                    <td><%= m.getRestaurantName() %></td>
                    <td><%= m.getCategory() %></td>
                    <td>
                        <form action="<%= ctx %>/admin/manage-menu" method="post" class="inline-form">
                            <input type="hidden" name="action" value="updatePrice">
                            <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                            <input type="number" step="0.01" name="price" value="<%= m.getPrice() %>">
                            <button class="btn-sm secondary" type="submit">Save</button>
                        </form>
                    </td>
                    <td>
                        <span class="status-pill <%= m.isAvailable() ? "active" : "inactive" %>">
                            <%= m.isAvailable() ? "Available" : "Unavailable" %>
                        </span>
                    </td>
                    <td class="action-cell">
                        <form action="<%= ctx %>/admin/manage-menu" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="toggleAvailable">
                            <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                            <input type="hidden" name="available" value="<%= !m.isAvailable() %>">
                            <button class="btn-sm secondary" type="submit"><%= m.isAvailable() ? "Mark Unavailable" : "Mark Available" %></button>
                        </form>
                        <form action="<%= ctx %>/admin/manage-menu" method="post" style="display:inline;" onsubmit="return confirm('Remove this item?');">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                            <button class="btn-sm danger" type="submit">Remove</button>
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