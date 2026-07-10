package com.chopdash.servlet;

import com.chopdash.dao.CartDAO;
import com.chopdash.dao.OrderDAO;
import com.chopdash.model.CartItem;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Simulates a payment gateway confirmation and then places the order.
 * In production this would integrate Razorpay/Stripe; here we simulate success
 * and persist the order + order_items transactionally via OrderDAO.
 */
@WebServlet("/payment")
public class PaymentServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
        String paymentMethod = req.getParameter("paymentMethod");
        String deliveryAddress = req.getParameter("deliveryAddress");

        List<CartItem> items = cartDAO.getCartItems(userId);
        if (items.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }
        int restaurantId = items.get(0).getRestaurantId();
        double total = items.stream().mapToDouble(CartItem::getTotalPrice).sum();

        int orderId = orderDAO.placeOrder(userId, restaurantId, items, total, paymentMethod, deliveryAddress);
        if (orderId == -1) {
            req.setAttribute("error", "Payment succeeded but order could not be saved. Please contact support.");
            req.getRequestDispatcher("checkout.jsp").forward(req, resp);
            return;
        }
        resp.sendRedirect(req.getContextPath() + "/order-tracking?orderId=" + orderId);
    }
}
