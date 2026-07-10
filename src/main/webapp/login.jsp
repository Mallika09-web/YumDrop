<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String pageTitle = "login"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Login</title>
    <style>
        .password-wrapper { position: relative; }
        .password-wrapper input { padding-right: 45px !important; }

        .form-box .password-wrapper button.toggle-password {
            position: absolute !important;
            right: 12px !important;
            top: 50% !important;
            transform: translateY(-50%) !important;
            width: auto !important;
            height: auto !important;
            padding: 4px !important;
            margin: 0 !important;
            background: none !important;
            border: none !important;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            z-index: 2;
        }

        .toggle-password svg { width: 20px; height: 20px; stroke: #103b15; }
    </style>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="form-box">
        <h1>Login</h1>

        <% 
            String registered = request.getParameter("registered");
            if ("true".equals(registered)) {
        %>
            <p style="background:#d4edda; color:#256d45; padding:10px; border-radius:6px; font-size:13px; margin-bottom:15px;">
                Registration successful! Please login.
            </p>
        <% } %>

        <% 
            String error = (String) request.getAttribute("error");
            if (error != null) {
        %>
            <p style="background:#ffdada; color:#c0392b; padding:10px; border-radius:6px; font-size:13px; margin-bottom:15px;">
                <%= error %>
            </p>
        <% } %>

        <form action="login" method="post">
            <input type="email" name="email" placeholder="Email" required>

            <div class="password-wrapper">
                <input type="password" name="password" id="password" placeholder="Password" required>
                <button type="button" class="toggle-password" onclick="togglePassword()">
                    <svg id="eyeIcon" viewBox="0 0 24 24" fill="none" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                        <circle cx="12" cy="12" r="3"></circle>
                    </svg>
                </button>
            </div>

            <button type="submit" class="btn btn-primary" style="margin-top:15px;">Login</button>
        </form>

        <p style="text-align:center; margin-top:18px; font-size:13px;">
            Don't have an account? <a href="register.jsp" style="color:#c0392b; font-weight:bold;">Register here</a>
        </p>
    </div>

    <script>
        function togglePassword() {
            const input = document.getElementById('password');
            const eyeIcon = document.getElementById('eyeIcon');
            if (input.type === 'password') {
                input.type = 'text';
                eyeIcon.innerHTML = '<path d="M17.94 17.94A10.94 10.94 0 0 1 12 20c-7 0-11-8-11-8a21.6 21.6 0 0 1 5.06-6.06M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a21.6 21.6 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path><line x1="1" y1="1" x2="23" y2="23"></line>';
            } else {
                input.type = 'password';
                eyeIcon.innerHTML = '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path><circle cx="12" cy="12" r="3"></circle>';
            }
        }
    </script>

    <%@ include file="footer.jspf" %>
</body>
</html>