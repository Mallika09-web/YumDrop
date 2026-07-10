<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.chopdash.model.*, java.util.*" %>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/delivery.css">
<%
    String ctx = request.getContextPath();
    String currentPage = "reviews";
    List<Review> reviews = (List<Review>) request.getAttribute("reviews");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Reviews - YumDrop Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="admin-shell">
    <%@ include file="_sidebar.jspf" %>
    <div class="admin-main">
        <h1 class="page-title">Manage Reviews</h1>
        <p class="page-sub">View reviews, remove abusive ones, highlight top reviews on the homepage</p>

        <div class="admin-table-wrap">
            <table class="admin-table">
                <tr><th>ID</th><th>Customer</th><th>Comment</th><th>Rating</th><th>Highlighted</th><th>Actions</th></tr>
                <% if (reviews != null) for (Review r : reviews) { %>
                <tr>
                    <td>#<%= r.getReviewId() %></td>
                    <td><%= r.getUserName() %></td>
                    <td style="max-width:320px;"><%= r.getComment() %></td>
                    <td>&#9733; <%= r.getRating() %></td>
                    <td>
                        <span class="status-pill <%= r.isHighlighted() ? "active" : "inactive" %>">
                            <%= r.isHighlighted() ? "Yes" : "No" %>
                        </span>
                    </td>
                    <td class="action-cell">
                        <form action="<%= ctx %>/admin/manage-reviews" method="post" style="display:inline;">
                            <input type="hidden" name="action" value="<%= r.isHighlighted() ? "unhighlight" : "highlight" %>">
                            <input type="hidden" name="reviewId" value="<%= r.getReviewId() %>">
                            <button class="btn-sm secondary" type="submit"><%= r.isHighlighted() ? "Unhighlight" : "Highlight" %></button>
                        </form>
                        <form action="<%= ctx %>/admin/manage-reviews" method="post" style="display:inline;" onsubmit="return confirm('Delete this review?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="reviewId" value="<%= r.getReviewId() %>">
                            <button class="btn-sm danger" type="submit">Delete</button>
                        </form>
                    </td>
                </tr>
                <% } %>
            </table>
        </div>
    </div>
</div>
</body>
</html>