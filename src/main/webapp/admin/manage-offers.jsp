<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "offers";
    List<Offer> offers = (List<Offer>) request.getAttribute("offers");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Offers - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Offers</h1>
        <p class="page-sub">Create festival offers, coupon codes, and discounts</p>

        <div class="admin-card">
            <h3>Create Offer</h3>
            <form action="<%= ctx %>/admin/manage-offers" method="post">
                <input type="hidden" name="action" value="add">
                <div class="admin-form-grid">
                    <div class="form-group">
                        <label>Title</label>
                        <input type="text" name="title" required>
                    </div>
                    <div class="form-group">
                        <label>Discount %</label>
                        <input type="number" name="discountPercentage" required>
                    </div>
                    <div class="form-group">
                        <label>Coupon Code</label>
                        <input type="text" name="couponCode" required>
                    </div>
                    <div class="form-group">
                        <label>Image URL</label>
                        <input type="text" name="image" placeholder="https://...">
                    </div>
                    <div class="form-group span-2">
                        <label>Description</label>
                        <input type="text" name="description">
                    </div>
                </div>
                <button class="btn btn-primary" type="submit">Create Offer</button>
            </form>
        </div>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr><th>ID</th><th>Title</th><th>Discount</th><th>Coupon</th><th>Status</th><th>Actions</th></tr>
                <% if (offers != null) for (Offer o : offers) { %>
                <tr>
                    <td>#<%= o.getOfferId() %></td>
                    <td><%= o.getTitle() %></td>
                    <td><%= o.getDiscountPercentage() %>%</td>
                    <td><%= o.getCouponCode() %></td>
                    <td>
                        <span class="status-pill <%= o.isActive() ? "active" : "inactive" %>">
                            <%= o.isActive() ? "Active" : "Inactive" %>
                        </span>
                    </td>
                    <td class="action-cell">
                        <form action="<%= ctx %>/admin/manage-offers" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="toggleActive">
                            <input type="hidden" name="offerId" value="<%= o.getOfferId() %>">
                            <input type="hidden" name="active" value="<%= !o.isActive() %>">
                            <button class="btn-sm secondary" type="submit"><%= o.isActive() ? "Deactivate" : "Activate" %></button>
                        </form>
                        <form action="<%= ctx %>/admin/manage-offers" method="post" style="display:inline;" onsubmit="return confirm('Delete this offer?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="offerId" value="<%= o.getOfferId() %>">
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