package com.feedforward.controller;

import com.feedforward.dao.FoodDAO;
import com.feedforward.dto.User;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;

@WebServlet("/addFood")
public class FoodPostServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null || !user.getRole().equalsIgnoreCase("donor")) {
            resp.sendRedirect("login.jsp");
            return;
        }

        String title = req.getParameter("title");
        String description = req.getParameter("description");
        String quantity = req.getParameter("quantity");
        String foodType = req.getParameter("food_type");
        String expiry = req.getParameter("expiry_time");
        String pickup = req.getParameter("pickup_address");

        FoodDAO dao = new FoodDAO();
        boolean result = dao.addFood(user.getId(), title, description, quantity, foodType, expiry, pickup);

        if (result) {
            resp.sendRedirect("donor-dashboard.jsp?success=1");
        } else {
            resp.sendRedirect("donor-dashboard.jsp?error=1");
        }
    }
}
