package com.feedforward.controller;

import java.io.IOException;
import java.util.List;

import com.feedforward.dao.FoodRequestDAO;
import com.feedforward.dto.FoodRequest;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AdminViewReceiverRequestsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int receiverId = Integer.parseInt(request.getParameter("receiverId"));

        FoodRequestDAO dao = new FoodRequestDAO();
        List<FoodRequest> requests = dao.getRequestsByReceiver(receiverId);

        request.setAttribute("requests", requests);
        request.setAttribute("receiverId", receiverId);

        RequestDispatcher rd = request.getRequestDispatcher("admin-view-receiver-requests.jsp");
        rd.forward(request, response);
    }
}
