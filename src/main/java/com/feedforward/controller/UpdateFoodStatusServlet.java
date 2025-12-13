package com.feedforward.controller;

import com.feedforward.dao.FoodDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/UpdateFoodStatus")
public class UpdateFoodStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int foodId = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        FoodDAO dao = new FoodDAO();
        boolean updated = dao.updateFoodStatus(foodId, status);

        if (updated) {
            response.sendRedirect("AdminFoodPostsServlet");
        } else {
            response.getWriter().write("Error updating status.");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doPost(request, response);
    }
}
