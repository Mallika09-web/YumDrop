package com.chopdash.servlet;

import com.chopdash.dao.UserDAO;
import com.chopdash.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String name = req.getParameter("userName");
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        String address = req.getParameter("address");
        String phone = req.getParameter("phNo");

        if (userDAO.emailExists(email)) {
            req.setAttribute("error", "An account with this email already exists.");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
            return;
        }

        User u = new User();
        u.setUserName(name);
        u.setEmail(email);
        u.setPassword(password); // DAO hashes it before storing - plain text never persisted
        u.setAddress(address);
        try {
            u.setPhNo(Long.parseLong(phone));
        } catch (NumberFormatException e) {
            u.setPhNo(0);
        }
        u.setRole("USER");

        boolean ok = userDAO.register(u);
        if (ok) {
            resp.sendRedirect("login.jsp?registered=true");
        } else {
            req.setAttribute("error", "Registration failed. Please try again.");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
        }
    }
}
