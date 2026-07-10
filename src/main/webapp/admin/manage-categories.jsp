<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "categories";
    List<Category> categories = (List<Category>) request.getAttribute("categories");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Categories - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Categories</h1>
        <p class="page-sub">Pizza, Biryani, Burgers, Desserts, and more</p>

        <div class="admin-card">
            <h3>Add Category</h3>
            <form action="<%= ctx %>/admin/manage-categories" method="post">
                <input type="hidden" name="action" value="add">
                <div class="admin-form-grid">
                    <div class="form-group">
                        <label>Category Name</label>
                        <input type="text" name="categoryName" required>
                    </div>
                    <div class="form-group">
                        <label>Image URL</label>
                        <input type="text" name="imageUrl" placeholder="https://...">
                    </div>
                </div>
                <button class="btn btn-primary" type="submit">Add Category</button>
            </form>
        </div>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr><th>ID</th><th>Image</th><th>Name</th><th>Actions</th></tr>
                <% if (categories != null) for (Category c : categories) { %>
                <tr>
                    <td>#<%= c.getCategoryId() %></td>
                    <td><img src="<%= c.getImageUrl() %>" style="width:40px;height:40px;border-radius:50%;object-fit:cover;"></td>
                    <td><%= c.getCategoryName() %></td>
                    <td class="action-cell">
                        <form action="<%= ctx %>/admin/manage-categories" method="post" style="display:inline;" onsubmit="return confirm('Delete this category?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="categoryId" value="<%= c.getCategoryId() %>">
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