package com.feedforward.controller;

import java.io.IOException;
import java.util.List;

import com.feedforward.dao.FoodDAO;
import com.feedforward.dto.Food;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;

@WebServlet("/AdminAllFoodPostsServlet")
public class AdminAllFoodPostsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

    	FoodDAO dao = new FoodDAO();
    	List<Food> posts = dao.getAllFoodPosts();  // ✅ loads all status
    	request.setAttribute("posts", posts);
    	request.getRequestDispatcher("all-food-posts.jsp").forward(request, response);

    }
}
