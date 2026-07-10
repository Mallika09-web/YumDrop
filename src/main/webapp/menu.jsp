<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<%
    Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
    List<Menu> menuItems = (List<Menu>) request.getAttribute("menuItems");

    // group by category for display
    Map<String, List<Menu>> byCategory = new LinkedHashMap<>();
    if (menuItems != null) {
        for (Menu m : menuItems) {
            String cat = m.getCategory() == null ? "Other" : m.getCategory();
            byCategory.computeIfAbsent(cat, k -> new ArrayList<>()).add(m);
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title><%= restaurant != null ? restaurant.getName() : "Menu" %> - YumDrop</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<div class="topbar">
    <a class="logo" href="${pageContext.request.contextPath}/index.jsp"><span class="badge">&#127829;</span>YumDrop</a>
    <nav>
        <a href="${pageContext.request.contextPath}/restaurants">&larr; Back to Restaurants</a>
    </nav>
    <div class="actions">
        <a href="${pageContext.request.contextPath}/cart"><button class="btn secondary small">View Cart</button></a>
    </div>
</div>

<% if (restaurant != null) { %>
<div style="position:relative;">
    <img src="<%= restaurant.getImageUrl() %>" style="width:100%;height:220px;object-fit:cover;">
</div>
<div class="page-wrap">
    <h1 class="page-title"><%= restaurant.getName() %></h1>
    <p class="page-sub"><%= restaurant.getCuisineType() %> &bull; &#9733; <%= restaurant.getRating() %> &bull; <%= restaurant.getDeliveryTime() %> mins &bull; <%= restaurant.getAddress() %></p>

    <% for (Map.Entry<String, List<Menu>> entry : byCategory.entrySet()) { %>
        <h3 style="margin:30px 0 14px;"><%= entry.getKey() %></h3>
        <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:16px;">
        <% for (Menu m : entry.getValue()) { %>
            <div class="card" style="display:flex;gap:14px;">
                <img src="<%= m.getImageUrl() %>" style="width:90px;height:90px;object-fit:cover;border-radius:10px;flex-shrink:0;">
                <div style="flex:1;">
                    <div style="font-weight:700;font-size:15px;"><%= m.getItemName() %></div>
                    <div style="font-size:12px;color:var(--text-muted);margin:4px 0 10px;"><%= m.getDescription() %></div>
                    <div style="display:flex;justify-content:space-between;align-items:center;">
                        <span style="font-weight:700;">&#8377;<%= m.getPrice() %></span>
                        <% if (m.isAvailable()) { %>
                        <form action="${pageContext.request.contextPath}/cart" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="menuId" value="<%= m.getMenuId() %>">
                            <input type="hidden" name="quantity" value="1">
                            <button class="btn small" type="submit">Add +</button>
                        </form>
                        <% } else { %>
                        <span style="font-size:11px;color:#b0271a;font-weight:700;">Unavailable</span>
                        <% } %>
                    </div>
                </div>
            </div>
        <% } %>
        </div>
    <% } %>
</div>
<% } else { %>
<div class="page-wrap"><div class="empty-state">Restaurant not found.</div></div>
<% } %>
</body>
</html>
