<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<% String pageTitle = ""; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - ${restaurant.name}</title>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="page-container">
        <h1>${restaurant.name}</h1>
        <p>${restaurant.cuisineType} &middot; ${restaurant.address} &middot; ${restaurant.deliveryTime} mins &middot; ${restaurant.rating} &#9733;</p>

        <c:if test="${empty menuList}">
            <p>No menu items available right now.</p>
        </c:if>

        <div class="grid" style="margin-top:30px;">
            <c:forEach var="item" items="${menuList}">
                <div class="card">
                    <img src="${item.imageUrl}" alt="${item.itemName}">
                    <div class="card-body">
                        <h3>${item.itemName}</h3>
                        <p>${item.description}</p>
                        <p><strong>&#8377; ${item.price}</strong></p>
                        <form action="cart" method="post">
                            <input type="hidden" name="action" value="add">
                            <input type="hidden" name="menuId" value="${item.menuId}">
                            <input type="hidden" name="quantity" value="1">
                            <button type="submit" class="btn btn-primary" ${!item.available ? 'disabled' : ''}>
                                ${item.available ? 'Add to Cart' : 'Unavailable'}
                            </button>
                        </form>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>