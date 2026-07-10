<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "delivery";
    List<User> agents = (List<User>) request.getAttribute("agents");
    List<Order> activeOrders = (List<Order>) request.getAttribute("activeOrders");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Delivery Agents - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Delivery Agents</h1>
        <p class="page-sub">Add agents, assign orders, track delivery status, remove inactive agents</p>

        <div class="admin-card">
            <h3>Add Delivery Agent</h3>
            <form action="<%= ctx %>/admin/manage-delivery" method="post">
                <input type="hidden" name="action" value="add">
                <div class="admin-form-grid">
                    <div class="form-group">
                        <label>Full Name</label>
                        <input type="text" name="userName" required>
                    </div>
                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" name="email" required>
                    </div>
                    <div class="form-group">
                        <label>Temporary Password</label>
                        <input type="password" name="password" required>
                    </div>
                    <div class="form-group">
                        <label>Phone</label>
                        <input type="tel" name="phNo" required>
                    </div>
                    <div class="form-group span-2">
                        <label>Address</label>
                        <input type="text" name="address" required>
                    </div>
                </div>
                <button class="btn btn-primary" type="submit">Add Agent</button>
            </form>
        </div>

        <h3 style="color:var(--forest); font-size:18px; margin-bottom:15px;">Delivery Agents</h3>
        <div class="admin-table-wrap" style="margin-bottom:34px;">
            <table class="admin-table">
                <tr><th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Actions</th></tr>
                <% if (agents != null) for (User a : agents) { %>
                <tr>
                    <td>#<%= a.getUserId() %></td>
                    <td><%= a.getUserName() %></td>
                    <td><%= a.getEmail() %></td>
                    <td><%= a.getPhNo() %></td>
                    <td class="action-cell">
                        <form action="<%= ctx %>/admin/manage-delivery" method="post" onsubmit="return confirm('Remove this agent?');">
                            <input type="hidden" name="action" value="remove">
                            <input type="hidden" name="userId" value="<%= a.getUserId() %>">
                            <button class="btn-sm danger" type="submit">Remove</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>

        <h3 style="color:var(--forest); font-size:18px; margin-bottom:15px;">Track Delivery Status</h3>
        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr><th>Order ID</th><th>Customer</th><th>Agent</th><th>Status</th></tr>
                <% if (activeOrders != null) for (Order o : activeOrders) { %>
                <tr>
                    <td>#<%= o.getOrderId() %></td>
                    <td><%= o.getCustomerName() %></td>
                    <td><%= o.getDeliveryAgentId() != null ? "Agent #" + o.getDeliveryAgentId() : "Unassigned" %></td>
                    <td><span class="status-pill <%= o.getStatus() %>"><%= o.getStatus().replace("_"," ") %></span></td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</div>
</body>
</html>