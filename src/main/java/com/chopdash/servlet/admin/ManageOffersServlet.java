package com.chopdash.servlet.admin;

import com.chopdash.dao.OfferDAO;
import com.chopdash.model.Offer;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/manage-offers")
public class ManageOffersServlet extends HttpServlet {

    private final OfferDAO offerDAO = new OfferDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setAttribute("offers", offerDAO.getAll(false));
        req.getRequestDispatcher("/admin/manage-offers.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        switch (action) {
            case "add": {
                Offer o = new Offer();
                o.setTitle(req.getParameter("title"));
                o.setDescription(req.getParameter("description"));
                o.setDiscountPercentage(Integer.parseInt(req.getParameter("discountPercentage")));
                o.setCouponCode(req.getParameter("couponCode"));
                o.setImage(req.getParameter("image"));
                o.setActive(true);
                offerDAO.add(o);
                break;
            }
            case "toggleActive":
                offerDAO.setActive(Integer.parseInt(req.getParameter("offerId")),
                        Boolean.parseBoolean(req.getParameter("active")));
                break;
            case "delete":
                offerDAO.delete(Integer.parseInt(req.getParameter("offerId")));
                break;
        }
        resp.sendRedirect(req.getContextPath() + "/admin/manage-offers");
    }
}
