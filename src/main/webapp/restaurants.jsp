<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<% String pageTitle = "restaurants"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Restaurants</title>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="page-container">
        <h1>Hi ${sessionScope.userName != null ? sessionScope.userName : 'there'}, what are you craving today?</h1>

        <form action="restaurants" method="get" style="margin-bottom: 30px; display:flex; gap:10px;">
            <input type="text" name="q" placeholder="Search restaurants or cuisines..."
                   style="flex:1; padding:12px 16px; border:1px solid #dbe2dc; border-radius:6px; font-size:14px;">
            <button type="submit" class="btn btn-primary">Search</button>
        </form>

        <c:if test="${empty restaurants}">
            <p>No restaurants available right now. Please check back soon!</p>
        </c:if>

        <div class="grid">
            <c:forEach var="r" items="${restaurants}">
                <div class="card">
                    <img src="${r.imageUrl}" alt="${r.name}">
                    <div class="card-body">
                        <h3>${r.name}</h3>
                        <p>${r.cuisineType} &middot; ${r.rating} &#9733; &middot; ${r.deliveryTime} mins</p>
                        <a href="restaurants?id=${r.restaurantId}" class="btn btn-accent">View Menu</a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>