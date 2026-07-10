<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<% String pageTitle = "checkout"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Checkout</title>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="page-container" style="max-width: 700px;">
        <a href="cart" style="color:#103b15; font-size:14px;">&larr; Back to Cart</a>

        <h1 style="margin-top:15px;">Checkout</h1>
        <p style="margin-bottom:30px;">Confirm your delivery details and payment method.</p>

        <% 
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <p style="background:#ffdada; color:#c0392b; padding:10px; border-radius:6px; font-size:13px; margin-bottom:15px;">
                <%= error %>
            </p>
        <% } %>

        <div class="form-box" style="margin:0 0 30px 0; max-width:100%;">
            <form action="checkout" method="post">
                <label style="display:block; font-size:14px; color:#103b15; margin-bottom:6px; font-weight:600;">Delivery Address</label>
                <textarea name="address" rows="3" placeholder="Enter your delivery address" required></textarea>

                <label style="display:block; font-size:14px; color:#103b15; margin:15px 0 6px; font-weight:600;">Payment Method</label>
                <select name="paymentMethod" required>
                    <option value="">Select Payment Method</option>
                    <option value="COD">Cash on Delivery</option>
                    <option value="CARD">Card</option>
                    <option value="UPI">UPI</option>
                </select>

                <button type="submit" class="btn btn-primary" style="margin-top:10px;">
                    Place Order &amp; Pay &#8377; ${cartTotal + 30}
                </button>
            </form>
        </div>

        <h2 style="color:#103b15; font-size:22px; margin-bottom:15px;">Order Summary</h2>

        <table class="data-table">
            <c:forEach var="item" items="${cartItems}">
                <tr>
                    <td>${item.itemName} &times; ${item.quantity}</td>
                    <td style="text-align:right;">&#8377; ${item.totalPrice}</td>
                </tr>
            </c:forEach>
            <tr>
                <td>Delivery Fee</td>
                <td style="text-align:right;">&#8377; 30</td>
            </tr>
            <tr>
                <td><strong>Total</strong></td>
                <td style="text-align:right;"><strong>&#8377; ${cartTotal + 30}</strong></td>
            </tr>
        </table>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>