package com.feedforward.controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;

import com.feedforward.dao.FoodRequestDAO;
import com.feedforward.dto.User;

@WebServlet("/requestFood")
public class FoodRequestServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");

        // must be receiver
        if (user == null || !user.getRole().equalsIgnoreCase("receiver")) {
            resp.sendRedirect("login.jsp");
            return;
        }

        int receiverId = user.getId();
        int foodId = Integer.parseInt(req.getParameter("foodId"));  // FIXED NAME

        FoodRequestDAO dao = new FoodRequestDAO();  // FIXED DAO NAME
        boolean success = dao.addRequest(foodId, receiverId);  // FIXED ORDER

        if (success) {
            resp.sendRedirect("my-requests.jsp?success=1");
        } else {
            resp.sendRedirect("my-requests.jsp?error=1");
        }
    }
}
