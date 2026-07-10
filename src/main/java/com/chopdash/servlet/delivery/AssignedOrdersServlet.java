package com.chopdash.servlet.delivery;

import com.chopdash.dao.OrderDAO;
import com.chopdash.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/** Step 2 of delivery agent flow: shows orders assigned to this agent + unassigned pool to accept from. */
@WebServlet("/delivery/assigned-orders")
public class AssignedOrdersServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        int agentId = (Integer) session.getAttribute("userId");

        List<Order> myOrders = orderDAO.getByDeliveryAgent(agentId);
        List<Order> availableOrders = orderDAO.getUnassignedOrders();

        req.setAttribute("myOrders", myOrders);
        req.setAttribute("availableOrders", availableOrders);
        req.getRequestDispatcher("/delivery/assigned-orders.jsp").forward(req, resp);
    }
}
