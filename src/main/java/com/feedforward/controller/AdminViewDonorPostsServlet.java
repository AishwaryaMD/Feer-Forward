package com.feedforward.controller;

import java.io.IOException;
import java.util.List;

import com.feedforward.dao.FoodDAO;
import com.feedforward.dto.Food;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AdminViewDonorPostsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int donorId = Integer.parseInt(request.getParameter("donorId"));

        FoodDAO dao = new FoodDAO();
        List<Food> posts = dao.getPostsByDonorId(donorId);

        request.setAttribute("posts", posts);
        request.getRequestDispatcher("admin-view-donor-posts.jsp").forward(request, response);
    }
}
