package com.feedforward.controller;


import java.io.IOException;
import com.feedforward.dao.DonorDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class DeleteDonorServlet extends HttpServlet {

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int donorId = Integer.parseInt(request.getParameter("donorId"));

        DonorDAO dao = new DonorDAO();
        dao.deleteDonor(donorId);

        response.sendRedirect("AdminViewDonorsServlet");
    }
}
