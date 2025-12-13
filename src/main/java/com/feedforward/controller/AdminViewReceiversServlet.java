package com.feedforward.controller;

import java.io.IOException;
import java.util.List;

import com.feedforward.dao.UserDAO;
import com.feedforward.dto.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AdminViewReceiversServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UserDAO dao = new UserDAO();
        List<User> receivers = dao.getAllReceivers();

        request.setAttribute("receivers", receivers);

        RequestDispatcher rd = request.getRequestDispatcher("admin-view-receivers.jsp");
        rd.forward(request, response);
    }
}
