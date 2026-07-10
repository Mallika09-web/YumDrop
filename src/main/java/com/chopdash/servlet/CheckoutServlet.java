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

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {
    private final CartDAO cartDAO = new CartDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
        List<CartItem> items = cartDAO.getCartItems(userId);
        if (items.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }
        double total = items.stream().mapToDouble(CartItem::getTotalPrice).sum();
        req.setAttribute("cartItems", items);
        req.setAttribute("cartTotal", total);
        req.getRequestDispatcher("checkout.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        int userId = (Integer) session.getAttribute("userId");
        List<CartItem> items = cartDAO.getCartItems(userId);
        if (items.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }

        String address = req.getParameter("address");
        String paymentMethod = req.getParameter("paymentMethod");

        double deliveryFee = 30;
        double itemsTotal = items.stream().mapToDouble(CartItem::getTotalPrice).sum();
        double grandTotal = itemsTotal + deliveryFee;

        int restaurantId = items.get(0).getRestaurantId();

        int orderId = orderDAO.placeOrder(userId, restaurantId, items, grandTotal, paymentMethod, address);

        if (orderId == -1) {
            req.setAttribute("error", "Something went wrong placing your order. Please try again.");
            req.setAttribute("cartItems", items);
            req.setAttribute("cartTotal", itemsTotal);
            req.getRequestDispatcher("checkout.jsp").forward(req, resp);
            return;
        }

        req.setAttribute("orderId", orderId);
        req.getRequestDispatcher("order-confirmation.jsp").forward(req, resp);
    }
}