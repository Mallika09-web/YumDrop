package com.chopdash.servlet;

import com.chopdash.dao.OrderDAO;
import com.chopdash.model.Order;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/order-tracking")
public class OrderTrackingServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int orderId = Integer.parseInt(req.getParameter("orderId"));
        Order order = orderDAO.getById(orderId);
        req.setAttribute("order", order);
        req.getRequestDispatcher("order-tracking.jsp").forward(req, resp);
    }
}
