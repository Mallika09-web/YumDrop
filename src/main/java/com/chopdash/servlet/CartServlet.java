package com.chopdash.servlet;

import com.chopdash.dao.CartDAO;
import com.chopdash.dao.MenuDAO;
import com.chopdash.model.CartItem;
import com.chopdash.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * Handles view / add / update / remove for the logged-in user's cart.
 * action=add|update|remove|view via request parameter.
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private final CartDAO cartDAO = new CartDAO();
    private final MenuDAO menuDAO = new MenuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer userId = requireLogin(req, resp);
        if (userId == null) return;

        List<CartItem> items = cartDAO.getCartItems(userId);
        double total = items.stream().mapToDouble(CartItem::getTotalPrice).sum();
        req.setAttribute("cartItems", items);
        req.setAttribute("cartTotal", total);
        req.getRequestDispatcher("cart.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        Integer userId = requireLogin(req, resp);
        if (userId == null) return;

        String action = req.getParameter("action");
        if ("add".equals(action)) {
            int menuId = Integer.parseInt(req.getParameter("menuId"));
            int qty = Integer.parseInt(req.getParameter("quantity") != null ? req.getParameter("quantity") : "1");
            Menu m = menuDAO.getById(menuId);
            if (m != null) cartDAO.addItem(userId, menuId, qty, m.getPrice());
        } else if ("update".equals(action)) {
            int cartItemId = Integer.parseInt(req.getParameter("cartItemId"));
            int qty = Integer.parseInt(req.getParameter("quantity"));
            double unitPrice = Double.parseDouble(req.getParameter("unitPrice"));
            if (qty <= 0) {
                cartDAO.removeItem(cartItemId);
            } else {
                cartDAO.updateQuantity(cartItemId, qty, unitPrice);
            }
        } else if ("remove".equals(action)) {
            int cartItemId = Integer.parseInt(req.getParameter("cartItemId"));
            cartDAO.removeItem(cartItemId);
        }
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private Integer requireLogin(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return null;
        }
        return (Integer) session.getAttribute("userId");
    }
}
