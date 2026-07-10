<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String pageTitle = "checkout"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Order Confirmed</title>
    <style>
        .confetti-wrap {
            min-height: 70vh;
            display: flex;
            align-items: center;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .success-card {
            background: #fff;
            border-radius: 16px;
            padding: 60px 50px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0,0,0,0.12);
            max-width: 480px;
            position: relative;
            z-index: 2;
            animation: popIn 0.5s cubic-bezier(0.34, 1.56, 0.64, 1);
        }

        @keyframes popIn {
            0% { transform: scale(0.7); opacity: 0; }
            100% { transform: scale(1); opacity: 1; }
        }

        .check-circle {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: #2e8b57;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 25px;
            animation: pulse 1.4s ease-out infinite;
        }

        @keyframes pulse {
            0% { box-shadow: 0 0 0 0 rgba(46,139,87,0.4); }
            70% { box-shadow: 0 0 0 20px rgba(46,139,87,0); }
            100% { box-shadow: 0 0 0 0 rgba(46,139,87,0); }
        }

        .check-circle svg { width: 45px; height: 45px; stroke: #fff; stroke-width: 3; }

        .success-card h1 {
            color: #103b15;
            font-size: 28px;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .success-card p { color: #555; font-size: 15px; margin-bottom: 25px; line-height: 1.5; }

        .order-id-pill {
            display: inline-block;
            background: #fcf9f0;
            border: 1px solid #dbe2dc;
            padding: 8px 20px;
            border-radius: 20px;
            font-size: 14px;
            color: #103b15;
            font-weight: 700;
            margin-bottom: 30px;
        }

        .success-actions { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }

        .confetti {
            position: absolute;
            width: 8px;
            height: 8px;
            top: -10px;
            opacity: 0.9;
            animation: fall linear infinite;
        }

        @keyframes fall {
            to { transform: translateY(110vh) rotate(360deg); }
        }
    </style>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="confetti-wrap" id="confettiWrap">
        <div class="success-card">
            <div class="check-circle">
                <svg viewBox="0 0 24 24" fill="none" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="20 6 9 17 4 12"></polyline>
                </svg>
            </div>

            <h1>Order Placed!</h1>
            <p>Your food is being prepared and will be on its way shortly. You'll be able to track it live.</p>

            <div class="order-id-pill">Order #${orderId}</div>

            <div class="success-actions">
                <a href="order-tracking?orderId=${orderId}" class="btn btn-primary">Track Order</a>
                <a href="restaurants" class="btn btn-accent">Order More</a>
            </div>
        </div>
    </div>

    <script>
        const colors = ['#f7ea48', '#103b15', '#c0392b', '#2e8b57', '#fcf9f0'];
        const wrap = document.getElementById('confettiWrap');
        for (let i = 0; i < 40; i++) {
            const piece = document.createElement('div');
            piece.className = 'confetti';
            piece.style.left = Math.random() * 100 + '%';
            piece.style.background = colors[Math.floor(Math.random() * colors.length)];
            piece.style.animationDuration = (Math.random() * 2 + 2) + 's';
            piece.style.animationDelay = (Math.random() * 2) + 's';
            piece.style.width = piece.style.height = (Math.random() * 6 + 4) + 'px';
            wrap.appendChild(piece);
        }
        setTimeout(() => {
            document.querySelectorAll('.confetti').forEach(el => el.remove());
        }, 6000);
    </script>

    <%@ include file="footer.jspf" %>
</body>
</html>