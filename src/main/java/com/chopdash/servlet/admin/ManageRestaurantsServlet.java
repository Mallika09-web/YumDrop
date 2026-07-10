package com.chopdash.servlet.admin;

import com.chopdash.dao.RestaurantDAO;
import com.chopdash.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin/manage-restaurants")
public class ManageRestaurantsServlet extends HttpServlet {

    private final RestaurantDAO restaurantDAO = new RestaurantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("restaurants", restaurantDAO.getAll(false));
        req.getRequestDispatcher("/admin/manage-restaurants.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession(false);
        int adminId = (Integer) session.getAttribute("userId");

        switch (action) {
            case "add": {
                Restaurant r = new Restaurant();
                r.setName(req.getParameter("name"));
                r.setCuisineType(req.getParameter("cuisineType"));
                r.setDeliveryTime(parseIntSafe(req.getParameter("deliveryTime"), 30));
                r.setAddress(req.getParameter("address"));
                r.setAdminUserId(adminId);
                r.setRating(0);
                r.setActive(true);
                r.setImageUrl(req.getParameter("imageUrl"));
                restaurantDAO.add(r);
                break;
            }
            case "update": {
                Restaurant r = new Restaurant();
                r.setRestaurantId(Integer.parseInt(req.getParameter("restaurantId")));
                r.setName(req.getParameter("name"));
                r.setCuisineType(req.getParameter("cuisineType"));
                r.setDeliveryTime(parseIntSafe(req.getParameter("deliveryTime"), 30));
                r.setAddress(req.getParameter("address"));
                r.setRating(Double.parseDouble(req.getParameter("rating")));
                r.setImageUrl(req.getParameter("imageUrl"));
                restaurantDAO.update(r);
                break;
            }
            case "toggleActive": {
                int id = Integer.parseInt(req.getParameter("restaurantId"));
                boolean active = Boolean.parseBoolean(req.getParameter("active"));
                restaurantDAO.setActive(id, active);
                break;
            }
            case "delete": {
                restaurantDAO.delete(Integer.parseInt(req.getParameter("restaurantId")));
                break;
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-restaurants");
    }

    private int parseIntSafe(String s, int def) {
        try { return Integer.parseInt(s); } catch (Exception e) { return def; }
    }
}
