<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<% String pageTitle = "contact"; %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>YumDrop - Contact</title>
</head>
<body>
    <%@ include file="header.jspf" %>

    <div class="form-box">
        <h1>Contact Us</h1>
        <form action="ContactServlet" method="post">
            <input type="text" name="name" placeholder="Your Name" required>
            <input type="email" name="email" placeholder="Your Email" required>
            <textarea name="message" rows="5" placeholder="Your Message" required></textarea>
            <button type="submit" class="btn btn-primary">Send Message</button>
        </form>
    </div>

    <%@ include file="footer.jspf" %>
</body>
</html>