<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    List<Order> myOrders = (List<Order>) request.getAttribute("myOrders");
    List<Order> availableOrders = (List<Order>) request.getAttribute("availableOrders");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Deliveries - YumDrop</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
    <meta http-equiv="refresh" content="20">
    <style>
        .delivery-navbar {
            background: var(--olive);
            height: 80px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 0 40px;
        }
        .delivery-navbar .logo { color: var(--cream); font-size: 24px; letter-spacing: 2px; font-weight: 700; text-decoration: none; }
        .delivery-navbar .user-info { display: flex; align-items: center; gap: 18px; }
        .delivery-navbar .user-name { color: var(--cream); font-size: 14px; font-weight: 600; }
        .refresh-note {
            font-size: 12px;
            color: #888;
            margin-bottom: 25px;
            display: inline-block;
        }
        .section-heading {
            color: var(--forest);
            font-size: 20px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin: 35px 0 15px;
        }
        .empty-state {
            background: #fff;
            border-radius: 10px;
            padding: 40px;
            text-align: center;
            color: #666;
            font-size: 14px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }
    </style>
</head>
<body>
<div class="delivery-navbar">
    <a class="logo" href="<%= ctx %>/delivery/assigned-orders">&#127829; YUMDROP DELIVERY</a>
    <div class="user-info">
        <span class="user-name">Hi, <%= session.getAttribute("userName") %></span>
        <a href="<%= ctx %>/logout" class="order-btn">Logout</a>
    </div>
</div>

<div class="page-container">
    <h1>My Assigned Orders</h1>
    <p>Accept, pick up, and deliver orders. Status updates are visible to admin and the customer instantly.</p>
    <span class="refresh-note">&#8635; This page refreshes automatically every 20 seconds</span>

    <% if (myOrders == null || myOrders.isEmpty()) { %>
        <div class="empty-state">You have no active deliveries right now.</div>
    <% } else { %>
    <div class="admin-table-wrap" style="margin-bottom:15px;">
        <table class="admin-table">
            <tr>
                <th>Order ID</th><th>Customer</th><th>Restaurant</th><th>Pickup</th><th>Delivery</th><th>Amount</th><th>Status</th><th>Action</th>
            </tr>
            <% for (Order o : myOrders) {
                String status = o.getStatus() != null ? o.getStatus() : "UNKNOWN";
                String statusLabel = status.replace("_"," ");
            %>
            <tr>
                <td>#<%= o.getOrderId() %></td>
                <td><%= o.getCustomerName() %></td>
                <td><%= o.getRestaurantName() %></td>
                <td><%= o.getPickupAddress() %></td>
                <td><%= o.getDeliveryAddress() %></td>
                <td>&#8377; <%= o.getTotalAmount() %></td>
                <td><span class="status-pill <%= status %>"><%= statusLabel %></span></td>
                <td class="action-cell">
                    <% if ("ACCEPTED".equals(status) || "PREPARING".equals(status) || "READY_FOR_PICKUP".equals(status)) { %>
                    <form action="<%= ctx %>/delivery/update-status" method="post" style="display:inline;">
                        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                        <input type="hidden" name="action" value="pickup">
                        <button class="btn-sm secondary" type="submit">Mark Picked Up</button>
                    </form>
                    <% } else if ("OUT_FOR_DELIVERY".equals(status)) { %>
                    <form action="<%= ctx %>/delivery/update-status" method="post" style="display:inline;">
                        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                        <input type="hidden" name="action" value="deliver">
                        <button class="btn-sm secondary" type="submit">Mark Delivered</button>
                    </form>
                    <% } else { %>
                    &mdash;
                    <% } %>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
    <% } %>

    <h2 class="section-heading">Available Orders to Accept</h2>
    <% if (availableOrders == null || availableOrders.isEmpty()) { %>
        <div class="empty-state">No unassigned orders right now.</div>
    <% } else { %>
    <div class="admin-table-wrap">
        <table class="admin-table">
            <tr><th>Order ID</th><th>Customer</th><th>Restaurant</th><th>Pickup</th><th>Delivery</th><th>Amount</th><th>Status</th><th>Action</th></tr>
            <% for (Order o : availableOrders) {
                String status = o.getStatus() != null ? o.getStatus() : "UNKNOWN";
                String statusLabel = status.replace("_"," ");
            %>
            <tr>
                <td>#<%= o.getOrderId() %></td>
                <td><%= o.getCustomerName() %></td>
                <td><%= o.getRestaurantName() %></td>
                <td><%= o.getPickupAddress() %></td>
                <td><%= o.getDeliveryAddress() %></td>
                <td>&#8377; <%= o.getTotalAmount() %></td>
                <td><span class="status-pill <%= status %>"><%= statusLabel %></span></td>
                <td class="action-cell">
                    <form action="<%= ctx %>/delivery/update-status" method="post">
                        <input type="hidden" name="orderId" value="<%= o.getOrderId() %>">
                        <input type="hidden" name="action" value="accept">
                        <button class="btn-sm secondary" type="submit">Accept Delivery</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
    <% } %>
</div>
</body>
</html>