package com.chopdash.servlet;

import com.chopdash.dao.RestaurantDAO;
import com.chopdash.dao.MenuDAO;
import com.chopdash.model.Restaurant;
import com.chopdash.model.Menu;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/** Lists active Bangalore restaurants, or a single restaurant's detail via ?id= */
@WebServlet("/restaurants")
public class RestaurantServlet extends HttpServlet {
    private final RestaurantDAO restaurantDAO = new RestaurantDAO();
    private final MenuDAO menuDAO = new MenuDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idParam = req.getParameter("id");
        if (idParam != null) {
            int restaurantId = Integer.parseInt(idParam);
            Restaurant r = restaurantDAO.getById(restaurantId);
            List<Menu> menuList = menuDAO.getByRestaurant(restaurantId);
            req.setAttribute("restaurant", r);
            req.setAttribute("menuList", menuList);
            req.getRequestDispatcher("restaurant.jsp").forward(req, resp);
            return;
        }
        List<Restaurant> list = restaurantDAO.getAllActive();
        req.setAttribute("restaurants", list);
        req.getRequestDispatcher("restaurants.jsp").forward(req, resp);
    }
}