package com.chopdash.servlet.admin;

import com.chopdash.dao.OrderDAO;
import com.chopdash.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-users")
public class ManageUsersServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String viewOrdersOf = req.getParameter("orderHistoryOf");
        if (viewOrdersOf != null) {
            req.setAttribute("historyUser", userDAO.getById(Integer.parseInt(viewOrdersOf)));
            req.setAttribute("orders", orderDAO.getByUser(Integer.parseInt(viewOrdersOf)));
        }
        req.setAttribute("customers", userDAO.getAllCustomers());
        req.getRequestDispatcher("/admin/manage-users.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        int userId = Integer.parseInt(req.getParameter("userId"));
        if ("block".equals(action)) {
            userDAO.setBlocked(userId, true);
        } else if ("unblock".equals(action)) {
            userDAO.setBlocked(userId, false);
        } else if ("delete".equals(action)) {
            userDAO.delete(userId);
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-users");
    }
}
