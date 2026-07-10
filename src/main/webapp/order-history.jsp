<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<% String pageTitle = "orders"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Order History</title>
    <style>
        .orders-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 30px;
        }

        .orders-count {
            background: #103b15;
            color: #fcf9f0;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 700;
            letter-spacing: 0.5px;
        }

        .empty-state {
            background: #fff;
            border-radius: 10px;
            padding: 60px 40px;
            text-align: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }

        .empty-state .emoji { font-size: 48px; margin-bottom: 15px; }
        .empty-state h3 { color: #103b15; font-size: 20px; margin-bottom: 10px; }
        .empty-state p { color: #666; font-size: 14px; margin-bottom: 20px; }

        .order-card {
            background: #fff;
            border-radius: 10px;
            padding: 22px 26px;
            margin-bottom: 18px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            border-left: 4px solid transparent;
            transition: all 0.2s ease;
        }

        .order-card:hover {
            box-shadow: 0 6px 20px rgba(0,0,0,0.12);
            transform: translateY(-2px);
            border-left: 4px solid #f7ea48;
        }

        .order-info h3 { color: #103b15; font-size: 18px; margin-bottom: 8px; }
        .order-info p { color: #666; font-size: 13px; margin-bottom: 4px; line-height: 1.5; }
        .order-info p span { color: #103b15; font-weight: 600; }

        .order-right { text-align: right; display: flex; flex-direction: column; align-items: flex-end; gap: 10px; }

        .order-amount { font-size: 20px; color: #103b15; font-weight: 700; }

        .status-badge {
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            display: inline-block;
        }
        .status-PLACED { background: #fff3cd; color: #856404; }
        .status-ACCEPTED { background: #fde3cf; color: #a25b1a; }
        .status-PREPARING { background: #fde3cf; color: #a25b1a; }
        .status-READY_FOR_PICKUP { background: #d1ecf1; color: #0c5460; }
        .status-OUT_FOR_DELIVERY { background: #d1ecf1; color: #0c5460; }
        .status-DELIVERED { background: #d4edda; color: #256d45; }
        .status-CANCELLED { background: #f8d7da; color: #c0392b; }

        .track-link {
            font-size: 13px;
            color: #103b15;
            font-weight: 700;
            text-decoration: none;
            border-bottom: 2px solid #f7ea48;
            padding-bottom: 1px;
        }
        .track-link:hover { color: #0b2b0f; }
    </style>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="page-container">
        <div class="orders-header">
            <h1 style="margin-bottom:0;">Order History</h1>
            <c:if test="${not empty orders}">
                <span class="orders-count">${orders.size()} past order${orders.size() > 1 ? 's' : ''}</span>
            </c:if>
        </div>

        <c:if test="${empty orders}">
            <div class="empty-state">
                <div class="emoji">🍽️</div>
                <h3>No orders yet</h3>
                <p>Once you place an order, it'll show up here so you can track it or reorder easily.</p>
                <a href="restaurants" class="btn btn-primary">Browse Restaurants</a>
            </div>
        </c:if>

        <c:forEach var="o" items="${orders}">
            <div class="order-card">
                <div class="order-info">
                    <h3>${o.restaurantName}</h3>
                    <p><span>Order #${o.orderId}</span> &middot; ${o.orderDate}</p>
                    <p>Payment: ${o.paymentMethod} &middot; Delivered to: ${o.deliveryAddress}</p>
                </div>
                <div class="order-right">
                    <div class="order-amount">&#8377; ${o.totalAmount}</div>
                    <span class="status-badge status-${o.status}">${o.status}</span>
                    <a href="order-tracking?orderId=${o.orderId}" class="track-link">Track Order &rarr;</a>
                </div>
            </div>
        </c:forEach>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>