package com.chopdash.servlet.admin;

import com.chopdash.dao.OrderDAO;
import com.chopdash.dao.UserDAO;
import com.chopdash.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-delivery")
public class ManageDeliveryServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final OrderDAO orderDAO = new OrderDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("agents", userDAO.getAllDeliveryAgents());
        req.setAttribute("activeOrders", orderDAO.getAll());
        req.getRequestDispatcher("/admin/manage-delivery.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        switch (action) {
            case "add": {
                User u = new User();
                u.setUserName(req.getParameter("userName"));
                u.setEmail(req.getParameter("email"));
                u.setPassword(req.getParameter("password")); // hashed inside DAO
                u.setAddress(req.getParameter("address"));
                try { u.setPhNo(Long.parseLong(req.getParameter("phNo"))); } catch (Exception e) { u.setPhNo(0); }
                userDAO.addAgent(u);
                break;
            }
            case "assignOrder": {
                orderDAO.assignAgent(Integer.parseInt(req.getParameter("orderId")),
                        Integer.parseInt(req.getParameter("agentId")));
                break;
            }
            case "remove": {
                userDAO.delete(Integer.parseInt(req.getParameter("userId")));
                break;
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-delivery");
    }
}
