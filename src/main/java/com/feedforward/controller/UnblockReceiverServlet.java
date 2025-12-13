package com.feedforward.controller;

import java.io.IOException;
import com.feedforward.dao.ReceiverStatusDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/UnblockReceiverServlet")
public class UnblockReceiverServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int receiverId = Integer.parseInt(request.getParameter("receiverId"));

        ReceiverStatusDAO dao = new ReceiverStatusDAO();
        dao.updateStatus(receiverId, "approved");

        response.sendRedirect("AdminViewReceiversServlet");
    }
}
