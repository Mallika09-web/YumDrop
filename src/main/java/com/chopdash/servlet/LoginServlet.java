package com.chopdash.servlet;

import com.chopdash.dao.UserDAO;
import com.chopdash.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User u = userDAO.login(email, password);
        if (u == null) {
            req.setAttribute("error", "Invalid email/password, or your account has been blocked.");
            req.getRequestDispatcher("login.jsp").forward(req, resp);
            return;
        }

        HttpSession session = req.getSession();
        session.setAttribute("user", u);
        session.setAttribute("userId", u.getUserId());
        session.setAttribute("userName", u.getUserName());
        session.setAttribute("role", u.getRole());
        session.setMaxInactiveInterval(60 * 60); // 1 hour

        switch (u.getRole()) {
            case "ADMIN":
                resp.sendRedirect(req.getContextPath() + "/admin/dashboard");
                break;
            case "DELIVERY":
                resp.sendRedirect(req.getContextPath() + "/delivery/assigned-orders");
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/restaurants");
        }
    }
}
