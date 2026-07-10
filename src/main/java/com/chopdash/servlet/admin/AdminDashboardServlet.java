package com.chopdash.servlet.admin;

import com.chopdash.dao.OrderDAO;
import com.chopdash.dao.RestaurantDAO;
import com.chopdash.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();
    private final RestaurantDAO restaurantDAO = new RestaurantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("totalOrders", orderDAO.countAll());
        req.setAttribute("totalRevenue", orderDAO.sumRevenue());
        req.setAttribute("totalUsers", userDAO.getAllCustomers().size());
        req.setAttribute("totalRestaurants", restaurantDAO.getAll(false).size());
        req.setAttribute("activeDeliveries", orderDAO.countActiveDeliveries());
        req.setAttribute("bestSellingItem", orderDAO.bestSellingItem());
        req.getRequestDispatcher("/admin/admin-dashboard.jsp").forward(req, resp);
    }
}
