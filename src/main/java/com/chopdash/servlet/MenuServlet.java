package com.chopdash.servlet;

import com.chopdash.dao.MenuDAO;
import com.chopdash.dao.RestaurantDAO;
import com.chopdash.model.Menu;
import com.chopdash.model.Restaurant;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private final MenuDAO menuDAO = new MenuDAO();
    private final RestaurantDAO restaurantDAO = new RestaurantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
        Restaurant restaurant = restaurantDAO.getById(restaurantId);
        List<Menu> items = menuDAO.getByRestaurant(restaurantId);
        req.setAttribute("restaurant", restaurant);
        req.setAttribute("menuItems", items);
        req.getRequestDispatcher("menu.jsp").forward(req, resp);
    }
}
