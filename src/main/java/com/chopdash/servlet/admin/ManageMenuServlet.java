package com.chopdash.servlet.admin;

import com.chopdash.dao.MenuDAO;
import com.chopdash.dao.RestaurantDAO;
import com.chopdash.model.Menu;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-menu")
public class ManageMenuServlet extends HttpServlet {

    private final MenuDAO menuDAO = new MenuDAO();
    private final RestaurantDAO restaurantDAO = new RestaurantDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("menuItems", menuDAO.getAll());
        req.setAttribute("restaurants", restaurantDAO.getAll(false));
        req.getRequestDispatcher("/admin/manage-menu.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        switch (action) {
            case "add": {
                Menu m = new Menu();
                m.setRestaurantId(Integer.parseInt(req.getParameter("restaurantId")));
                m.setItemName(req.getParameter("itemName"));
                m.setDescription(req.getParameter("description"));
                m.setPrice(Double.parseDouble(req.getParameter("price")));
                m.setAvailable(true);
                m.setCategory(req.getParameter("category"));
                m.setImageUrl(req.getParameter("imageUrl"));
                menuDAO.add(m);
                break;
            }
            case "update": {
                Menu m = new Menu();
                m.setMenuId(Integer.parseInt(req.getParameter("menuId")));
                m.setItemName(req.getParameter("itemName"));
                m.setDescription(req.getParameter("description"));
                m.setPrice(Double.parseDouble(req.getParameter("price")));
                m.setAvailable(req.getParameter("available") != null);
                m.setCategory(req.getParameter("category"));
                m.setImageUrl(req.getParameter("imageUrl"));
                menuDAO.update(m);
                break;
            }
            case "updatePrice": {
                menuDAO.updatePrice(Integer.parseInt(req.getParameter("menuId")),
                        Double.parseDouble(req.getParameter("price")));
                break;
            }
            case "toggleAvailable": {
                menuDAO.setAvailable(Integer.parseInt(req.getParameter("menuId")),
                        Boolean.parseBoolean(req.getParameter("available")));
                break;
            }
            case "remove": {
                // Soft delete keeps historical order records valid
                menuDAO.softDelete(Integer.parseInt(req.getParameter("menuId")));
                break;
            }
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-menu");
    }
}
