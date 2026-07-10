package com.chopdash.servlet.admin;

import com.chopdash.dao.ReviewDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-reviews")
public class ManageReviewsServlet extends HttpServlet {

    private final ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("reviews", reviewDAO.getAll());
        req.getRequestDispatcher("/admin/manage-reviews.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        int reviewId = Integer.parseInt(req.getParameter("reviewId"));
        if ("highlight".equals(action)) {
            reviewDAO.setHighlighted(reviewId, true);
        } else if ("unhighlight".equals(action)) {
            reviewDAO.setHighlighted(reviewId, false);
        } else if ("delete".equals(action)) {
            reviewDAO.delete(reviewId);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-reviews");
    }
}
