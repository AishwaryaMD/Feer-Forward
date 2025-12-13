package com.feedforward.controller;


import java.io.IOException;
import java.util.List;

import com.feedforward.dao.FoodDAO;
import com.feedforward.dto.Food;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/AdminFoodPostsServlet")
public class AdminFoodPostsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        FoodDAO dao = new FoodDAO();
        List<Food> posts = dao.getAllFoodPosts();  // Loads ALL posts with ALL status

        request.setAttribute("posts", posts);
        request.getRequestDispatcher("admin-all-food-posts.jsp").forward(request, response);

    }
}
