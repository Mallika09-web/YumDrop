<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "users";
    List<User> customers = (List<User>) request.getAttribute("customers");
    User historyUser = (User) request.getAttribute("historyUser");
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Users - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Users</h1>
        <p class="page-sub">View customers, block/unblock accounts, delete fake accounts, or view order history</p>

        <% if (historyUser != null) { %>
        <div class="admin-card">
            <h3>Order history for <%= historyUser.getUserName() %></h3>
            <% if (orders == null || orders.isEmpty()) { %>
                <p style="font-size:13px; color:#666;">No orders placed yet.</p>
            <% } else { %>
            <div class="admin-table-wrap">
                <table class="admin-table">
                    <tr><th>Order ID</th><th>Restaurant</th><th>Date</th><th>Amount</th><th>Status</th></tr>
                    <% for (Order o : orders) { %>
                    <tr>
                        <td>#<%= o.getOrderId() %></td>
                        <td><%= o.getRestaurantName() %></td>
                        <td><%= o.getOrderDate() %></td>
                        <td>&#8377; <%= o.getTotalAmount() %></td>
                        <td><span class="status-pill <%= o.getStatus() %>"><%= o.getStatus().replace("_"," ") %></span></td>
                    </tr>
                    <% } %>
                </table>
            </div>
            <% } %>
        </div>
        <% } %>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Joined</th><th>Status</th><th>Actions</th></tr>
                <% if (customers != null) for (User u : customers) { %>
                <tr>
                    <td>#<%= u.getUserId() %></td>
                    <td><%= u.getUserName() %></td>
                    <td><%= u.getEmail() %></td>
                    <td><%= u.getPhNo() %></td>
                    <td><%= u.getCreatedDate() %></td>
                    <td>
                        <span class="status-pill <%= u.isBlocked() ? "inactive" : "active" %>">
                            <%= u.isBlocked() ? "Blocked" : "Active" %>
                        </span>
                    </td>
                    <td class="action-cell">
                        <a href="<%= ctx %>/admin/manage-users?orderHistoryOf=<%= u.getUserId() %>">
                            <button class="btn-sm secondary" type="button">Orders</button>
                        </a>
                        <form action="<%= ctx %>/admin/manage-users" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="<%= u.isBlocked() ? "unblock" : "block" %>">
                            <input type="hidden" name="userId" value="<%= u.getUserId() %>">
                            <button class="btn-sm secondary" type="submit"><%= u.isBlocked() ? "Unblock" : "Block" %></button>
                        </form>
                        <form action="<%= ctx %>/admin/manage-users" method="post" style="display:inline;" onsubmit="return confirm('Delete this account?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="userId" value="<%= u.getUserId() %>">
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