package com.feedforward.controller;

import java.io.IOException;
import java.util.List;
import com.feedforward.dao.FoodDAO;
import com.feedforward.dto.Food;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class AdminViewFoodPostsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        FoodDAO dao = new FoodDAO();
        List<Food> posts = dao.getAllAvailableFood();  // you already have this method

        request.setAttribute("posts", posts);

        RequestDispatcher rd = request.getRequestDispatcher("admin-view-food-posts.jsp");
        rd.forward(request, response);
    }
}

