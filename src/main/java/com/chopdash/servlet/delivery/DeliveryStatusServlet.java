package com.chopdash.servlet.delivery;

import com.chopdash.dao.OrderDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * Handles the delivery agent's action buttons:
 * action=accept   -> agent claims an unassigned order (status -> ACCEPTED)
 * action=pickup   -> status -> OUT_FOR_DELIVERY (agent has picked up the food)
 * action=deliver  -> status -> DELIVERED
 * Status changes are immediately visible to both admin and the customer since they read from the same orders table.
 */
@WebServlet("/delivery/update-status")
public class DeliveryStatusServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        int agentId = (Integer) session.getAttribute("userId");

        int orderId = Integer.parseInt(req.getParameter("orderId"));
        String action = req.getParameter("action");

        switch (action) {
            case "accept":
                orderDAO.acceptOrder(orderId, agentId);
                break;
            case "pickup":
                orderDAO.updateStatus(orderId, "OUT_FOR_DELIVERY");
                break;
            case "deliver":
                orderDAO.updateStatus(orderId, "DELIVERED");
                break;
            default:
                break;
        }
        resp.sendRedirect(req.getContextPath() + "/delivery/assigned-orders");
    }
}
