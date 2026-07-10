<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<% String pageTitle = "cart"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Your Cart</title>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="page-container">
        <h1>Your Cart</h1>

        <c:if test="${empty cartItems}">
            <p>Your cart is empty. <a href="restaurants">Browse restaurants</a> to add something delicious.</p>
        </c:if>

        <c:if test="${not empty cartItems}">
            <table class="data-table">
                <tr>
                    <th>Item</th>
                    <th>Unit Price</th>
                    <th>Quantity</th>
                    <th>Subtotal</th>
                    <th></th>
                </tr>
                <c:forEach var="item" items="${cartItems}">
                    <tr>
                        <td>${item.itemName}</td>
                        <td>&#8377; ${item.price}</td>
                        <td>
                            <form action="cart" method="post" style="display:flex; gap:8px; align-items:center;">
                                <input type="hidden" name="action" value="update">
                                <input type="hidden" name="cartItemId" value="${item.cartItemId}">
                                <input type="hidden" name="unitPrice" value="${item.price}">
                                <input type="number" name="quantity" value="${item.quantity}" min="0" style="width:60px; padding:6px;">
                                <button type="submit" class="btn btn-primary" style="padding:6px 12px; font-size:12px;">Update</button>
                            </form>
                        </td>
                        <td>&#8377; ${item.totalPrice}</td>
                        <td>
                            <form action="cart" method="post">
                                <input type="hidden" name="action" value="remove">
                                <input type="hidden" name="cartItemId" value="${item.cartItemId}">
                                <button type="submit" style="background:none;border:none;color:#c0392b;cursor:pointer;">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </table>

            <div style="text-align:right; margin-top:25px;">
                <p style="font-size:18px; color:#103b15; margin-bottom:15px;"><strong>Total: &#8377; ${cartTotal}</strong></p>
                <a href="checkout" class="btn btn-primary">Proceed to Checkout</a>
            </div>
        </c:if>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>