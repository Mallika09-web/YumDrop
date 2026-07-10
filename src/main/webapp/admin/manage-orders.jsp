<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    String ctx = request.getContextPath();
    String currentPage = "orders";
    List<Order> orders = (List<Order>) request.getAttribute("orders");
    List<User> deliveryAgents = (List<User>) request.getAttribute("deliveryAgents");
    String[] statuses = {"PLACED","ACCEPTED","PREPARING","READY_FOR_PICKUP","OUT_FOR_DELIVERY","DELIVERED","CANCELLED"};
    String activeFilter = request.getParameter("status");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Orders - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Orders</h1>
        <p class="page-sub">Track pending, processing, delivered and cancelled orders. Manually update status or assign a delivery agent.</p>

        <div class="filter-tabs">
            <a href="<%= ctx %>/admin/manage-orders" class="<%= activeFilter == null ? "active" : "" %>">All</a>
            <% for (String s : statuses) { %>
                <a href="<%= ctx %>/admin/manage-orders?status=<%= s %>" class="<%= s.equals(activeFilter) ? "active" : "" %>"><%= s.replace("_"," ") %></a>
            <% } %>
        </div>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr>
                    <th>ID</th><th>Customer</th><th>Restaurant</th><th>Amount</th><th>Status</th><th>Agent</th><th>Current</th>
                </tr>
                <% if (orders != null) for (Order o : orders) { %>
                <tr>
                    <td>#<%= o.getOrderId() %></td>
                    <td><%= o.getCustomerName() %></td>
                    <td><%= o.getRestaurantName() %></td>
                    <td>&#8377; <%= o.getTotalAmount() %></td>
                    <td>
                        <form action="<%= ctx %>/admin/manage-orders" method="post" class="inline-form">
                            <input type="hidden" name="action" value="changeStatus">
                            <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                            <select name="status">
                                <% for (String s : statuses) { %>
                                <option value="<%= s %>" <%= s.equals(o.getStatus()) ? "selected" : "" %>><%= s.replace("_"," ") %></option>
                                <% } %>
                            </select>
                            <button class="btn-sm secondary" type="submit">Update</button>
                        </form>
                    </td>
                    <td>
                        <form action="<%= ctx %>/admin/manage-orders" method="post" class="inline-form">
                            <input type="hidden" name="action" value="assignAgent">
                            <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                            <select name="agentId">
                                <option value="">Unassigned</option>
                                <% if (deliveryAgents != null) for (User a : deliveryAgents) { %>
                                <option value="<%= a.getUserId() %>" <%= (o.getDeliveryAgentId() != null && o.getDeliveryAgentId() == a.getUserId()) ? "selected" : "" %>><%= a.getUserName() %></option>
                                <% } %>
                            </select>
                            <button class="btn-sm secondary" type="submit">Assign</button>
                        </form>
                    </td>
                    <td><span class="status-pill <%= o.getStatus() %>"><%= o.getStatus().replace("_"," ") %></span></td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</div>
</body>
</html>