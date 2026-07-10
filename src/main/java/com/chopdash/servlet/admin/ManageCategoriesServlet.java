package com.chopdash.servlet.admin;

import com.chopdash.dao.CategoryDAO;
import com.chopdash.model.Category;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-categories")
public class ManageCategoriesServlet extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("categories", categoryDAO.getAll());
        req.getRequestDispatcher("/admin/manage-categories.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        switch (action) {
            case "add": {
                Category c = new Category();
                c.setCategoryName(req.getParameter("categoryName"));
                c.setImageUrl(req.getParameter("imageUrl"));
                categoryDAO.add(c);
                break;
            }
            case "update": {
                Category c = new Category();
                c.setCategoryId(Integer.parseInt(req.getParameter("categoryId")));
                c.setCategoryName(req.getParameter("categoryName"));
                c.setImageUrl(req.getParameter("imageUrl"));
                categoryDAO.update(c);
                break;
            }
            case "delete":
                categoryDAO.delete(Integer.parseInt(req.getParameter("categoryId")));
                break;
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-categories");
    }
}
