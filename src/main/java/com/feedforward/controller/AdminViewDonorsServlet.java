package com.feedforward.controller;

import com.feedforward.dao.DonorDAO;
import com.feedforward.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.ServletException;

import java.io.IOException;
import java.util.List;

public class AdminViewDonorsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        DonorDAO dao = new DonorDAO();

        // Correct list type
        List<User> donors = dao.getAllDonors();

        request.setAttribute("donors", donors);

        RequestDispatcher rd = request.getRequestDispatcher("admin-view-donors.jsp");
        rd.forward(request, response);
    }
}
