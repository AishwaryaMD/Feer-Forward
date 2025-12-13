package com.feedforward.controller;

import java.io.IOException;

import com.feedforward.dao.UserDAO;
import com.feedforward.dao.ReceiverStatusDAO;
import com.feedforward.dao.RequestDAO;
import com.feedforward.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AdminReceiverProfileServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int receiverId = Integer.parseInt(request.getParameter("receiverId"));

        UserDAO userDao = new UserDAO();
        ReceiverStatusDAO statusDao = new ReceiverStatusDAO();
        RequestDAO requestDao = new RequestDAO();

        // 1. Fetch receiver details
        User receiver = userDao.getUserById(receiverId);

        // 2. Fetch receiver status
        String status = statusDao.getStatus(receiverId);

        // 3. Fetch request counts
        int totalRequests = requestDao.countRequests(receiverId);
        int approved = requestDao.countByStatus(receiverId, "approved");
        int rejected = requestDao.countByStatus(receiverId, "rejected");
        int pending = requestDao.countByStatus(receiverId, "pending");

        // Send to JSP
        request.setAttribute("receiver", receiver);
        request.setAttribute("status", status);
        request.setAttribute("total", totalRequests);
        request.setAttribute("approved", approved);
        request.setAttribute("rejected", rejected);
        request.setAttribute("pending", pending);

        RequestDispatcher rd = request.getRequestDispatcher("admin-receiver-profile.jsp");
        rd.forward(request, response);
    }
}
