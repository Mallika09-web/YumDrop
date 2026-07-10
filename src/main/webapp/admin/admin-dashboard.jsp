<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
<%
    String ctx = request.getContextPath();
    String currentPage = "dashboard";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - YumDrop</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Dashboard</h1>
        <p class="page-sub">Overview of YumDrop operations</p>

        <div class="stat-grid">
            <div class="stat-card">
                <div class="label">Total Orders</div>
                <div class="value"><%= request.getAttribute("totalOrders") %></div>
            </div>
            <div class="stat-card">
                <div class="label">Total Revenue</div>
                <div class="value">&#8377;<%= request.getAttribute("totalRevenue") %></div>
            </div>
            <div class="stat-card">
                <div class="label">Total Users</div>
                <div class="value"><%= request.getAttribute("totalUsers") %></div>
            </div>
            <div class="stat-card">
                <div class="label">Total Restaurants</div>
                <div class="value"><%= request.getAttribute("totalRestaurants") %></div>
            </div>
            <div class="stat-card">
                <div class="label">Active Deliveries</div>
                <div class="value"><%= request.getAttribute("activeDeliveries") %></div>
            </div>
            <div class="stat-card">
                <div class="label">Best Selling Item</div>
                <div class="value" style="font-size:18px;"><%= request.getAttribute("bestSellingItem") %></div>
            </div>
        </div>

        <div class="card" style="padding:24px 26px;">
            <h3 style="margin-top:0; color:var(--forest);">Quick Links</h3>
            <p style="font-size:13px; color:#666; margin-top:8px;">Use the sidebar to manage restaurants, menu items, orders, users, delivery agents, offers, categories, and reviews.</p>
        </div>
    </div>
</div>
</body>
</html>