package com.feedforward.controller;

import java.io.IOException;

import com.feedforward.dao.UserDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/DeleteReceiverServlet")
public class DeleteReceiverServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int receiverId = Integer.parseInt(request.getParameter("receiverId"));

        UserDAO dao = new UserDAO();
        dao.deleteUser(receiverId);

        response.sendRedirect("AdminViewReceiversServlet");
    }
}
