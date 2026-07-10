package com.chopdash.servlet.admin;

import com.chopdash.dao.OrderDAO;
import com.chopdash.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-orders")
public class ManageOrdersServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String statusFilter = req.getParameter("status");
        if (statusFilter != null && !statusFilter.isEmpty()) {
            req.setAttribute("orders", orderDAO.getByStatus(statusFilter));
        } else {
            req.setAttribute("orders", orderDAO.getAll());
        }
        req.setAttribute("deliveryAgents", userDAO.getAllDeliveryAgents());
        req.getRequestDispatcher("/admin/manage-orders.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        int orderId = Integer.parseInt(req.getParameter("orderId"));
        if ("changeStatus".equals(action)) {
            orderDAO.updateStatus(orderId, req.getParameter("status"));
        } else if ("assignAgent".equals(action)) {
            orderDAO.assignAgent(orderId, Integer.parseInt(req.getParameter("agentId")));
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-orders");
    }
}
