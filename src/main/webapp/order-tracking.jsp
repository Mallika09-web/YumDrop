<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<% 
    String pageTitle = "orders"; 
    com.chopdash.model.Order order = (com.chopdash.model.Order) request.getAttribute("order");
    String[] steps = {"PLACED", "ACCEPTED", "PREPARING", "READY_FOR_PICKUP", "OUT_FOR_DELIVERY", "DELIVERED"};
    int currentStep = -1;
    if (order != null && order.getStatus() != null) {
        for (int i = 0; i < steps.length; i++) {
            if (steps[i].equals(order.getStatus())) { currentStep = i; break; }
        }
    }
    request.setAttribute("stepLabels", steps);
    request.setAttribute("currentStep", currentStep);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Track Order</title>
    <style>
        .track-hero {
            text-align: center;
            margin-bottom: 35px;
        }

        .track-hero .emoji {
            font-size: 42px;
            margin-bottom: 10px;
            display: inline-block;
            animation: bounce 2s ease-in-out infinite;
        }

        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-8px); }
        }

        .status-badge-large {
            display: inline-block;
            padding: 9px 24px;
            border-radius: 24px;
            font-size: 13px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            margin-top: 10px;
        }
        .status-PLACED, .status-ACCEPTED, .status-PREPARING { background: #fff3cd; color: #856404; }
        .status-READY_FOR_PICKUP, .status-OUT_FOR_DELIVERY { background: #d1ecf1; color: #0c5460; }
        .status-DELIVERED { background: #d4edda; color: #256d45; }
        .status-CANCELLED { background: #f8d7da; color: #c0392b; }

        /* ---- Step Tracker ---- */
        .tracker {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin: 45px 0 40px;
            position: relative;
        }

        .tracker-line {
            position: absolute;
            top: 17px;
            left: 8%;
            right: 8%;
            height: 4px;
            background: #dbe2dc;
            border-radius: 4px;
            z-index: 0;
        }

        .tracker-line-fill {
            position: absolute;
            top: 17px;
            left: 8%;
            height: 4px;
            background: linear-gradient(90deg, #2e8b57, #f7ea48);
            border-radius: 4px;
            z-index: 1;
            transition: width 0.6s ease;
        }

        .tracker-step {
            position: relative;
            z-index: 2;
            flex: 1;
            text-align: center;
        }

        .tracker-dot {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: #dbe2dc;
            margin: 0 auto 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 15px;
            color: #999;
            font-weight: 700;
            border: 3px solid #fcf9f0;
            transition: all 0.3s ease;
        }

        .tracker-step.done .tracker-dot {
            background: #2e8b57;
            color: #fff;
        }

        .tracker-step.active .tracker-dot {
            background: #f7ea48;
            color: #103b15;
            box-shadow: 0 0 0 5px rgba(247,234,72,0.35);
            animation: activePulse 1.5s ease-in-out infinite;
        }

        @keyframes activePulse {
            0%, 100% { box-shadow: 0 0 0 5px rgba(247,234,72,0.35); }
            50% { box-shadow: 0 0 0 9px rgba(247,234,72,0.15); }
        }

        .tracker-label {
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            color: #999;
            font-weight: 600;
        }

        .tracker-step.done .tracker-label,
        .tracker-step.active .tracker-label { color: #103b15; }

        /* ---- Cards ---- */
        .track-card {
            background: #fff;
            border-radius: 12px;
            padding: 28px 30px;
            box-shadow: 0 2px 14px rgba(0,0,0,0.06);
            margin-bottom: 22px;
        }

        .track-card h3 {
            color: #103b15;
            font-size: 16px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 18px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f7ea48;
            display: inline-block;
        }

        .meta-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 16px;
        }

        .meta-item { font-size: 14px; }
        .meta-item .label { color: #999; font-size: 12px; text-transform: uppercase; letter-spacing: 0.4px; display: block; margin-bottom: 4px; }
        .meta-item .value { color: #103b15; font-weight: 600; }

        .cancelled-banner {
            background: #f8d7da;
            color: #c0392b;
            padding: 16px 20px;
            border-radius: 10px;
            font-weight: 600;
            margin-bottom: 25px;
            text-align: center;
        }
    </style>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="page-container" style="max-width: 800px;">
        <a href="order-history.jsp" style="color:#103b15; font-size:14px;">&larr; Back to Orders</a>

        <c:choose>
            <c:when test="${empty order}">
                <div class="track-card" style="text-align:center; margin-top:25px;">
                    <h1>Order Not Found</h1>
                    <p>We couldn't find this order. It may have been removed or the link is invalid.</p>
                    <a href="restaurants" class="btn btn-primary" style="margin-top:15px;">Browse Restaurants</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="track-hero" style="margin-top:20px;">
                    <div class="emoji">
                        <c:choose>
                            <c:when test="${order.status == 'DELIVERED'}">🎉</c:when>
                            <c:when test="${order.status == 'CANCELLED'}">😕</c:when>
                            <c:when test="${order.status == 'OUT_FOR_DELIVERY'}">🛵</c:when>
                            <c:when test="${order.status == 'PREPARING'}">👨‍🍳</c:when>
                            <c:otherwise>🍽️</c:otherwise>
                        </c:choose>
                    </div>
                    <h1 style="margin-bottom:0;">Order #${order.orderId}</h1>
                    <span class="status-badge-large status-${order.status}">${order.status}</span>
                </div>

                <c:if test="${order.status == 'CANCELLED'}">
                    <div class="cancelled-banner">This order was cancelled.</div>
                </c:if>

                <c:if test="${order.status != 'CANCELLED'}">
                    <div class="tracker">
                        <div class="tracker-line"></div>
                        <div class="tracker-line-fill" style="width: ${currentStep <= 0 ? 0 : (currentStep * 100 / (stepLabels.length - 1)) * 0.84}%;"></div>

                        <c:forEach var="label" items="${stepLabels}" varStatus="loop">
                            <div class="tracker-step ${loop.index < currentStep ? 'done' : (loop.index == currentStep ? 'active' : '')}">
                                <div class="tracker-dot">
                                    <c:choose>
                                        <c:when test="${loop.index < currentStep}">&#10003;</c:when>
                                        <c:otherwise>${loop.index + 1}</c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="tracker-label">${fn:replace(label, '_', ' ')}</div>
                            </div>
                        </c:forEach>
                    </div>
                </c:if>

                <div class="track-card">
                    <h3>Order Details</h3>
                    <div class="meta-grid">
                        <div class="meta-item">
                            <span class="label">Restaurant</span>
                            <span class="value">${order.restaurantName}</span>
                        </div>
                        <div class="meta-item">
                            <span class="label">Order Date</span>
                            <span class="value">${order.orderDate}</span>
                        </div>
                        <div class="meta-item">
                            <span class="label">Pickup Address</span>
                            <span class="value">${order.pickupAddress}</span>
                        </div>
                        <div class="meta-item">
                            <span class="label">Delivery Address</span>
                            <span class="value">${order.deliveryAddress}</span>
                        </div>
                        <div class="meta-item">
                            <span class="label">Payment Method</span>
                            <span class="value">${order.paymentMethod}</span>
                        </div>
                        <div class="meta-item">
                            <span class="label">Total Paid</span>
                            <span class="value">&#8377; ${order.totalAmount}</span>
                        </div>
                    </div>
                </div>

                <div class="track-card">
                    <h3>Items</h3>
                    <table class="data-table">
                        <c:forEach var="item" items="${order.items}">
                            <tr>
                                <td>${item.itemName} &times; ${item.quantity}</td>
                                <td style="text-align:right;">&#8377; ${item.itemTotal}</td>
                            </tr>
                        </c:forEach>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>