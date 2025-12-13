package com.feedforward.controller;

import java.io.IOException;
import java.util.List;

import com.feedforward.dao.FoodDAO;
import com.feedforward.dto.Food;

import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class AdminViewSingleDonorPostsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int donorId = Integer.parseInt(request.getParameter("donorId"));

        FoodDAO dao = new FoodDAO();
        List<Food> posts = dao.getFoodByDonorId(donorId);

        request.setAttribute("posts", posts);

        RequestDispatcher rd = request.getRequestDispatcher("admin-view-single-donor-posts.jsp");
        rd.forward(request, response);
    }
}
