package com.feedforward.controller;

import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;

import com.feedforward.dao.UserDAO;
import com.feedforward.dto.User;

@WebServlet("/register")
public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String name = req.getParameter("name");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String role = req.getParameter("role");
        String address = req.getParameter("address");

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPhone(phone);
        user.setPassword(password);
        user.setRole(role);
        user.setAddress(address);

        UserDAO dao = new UserDAO();
        boolean inserted = dao.registerUser(user);

        if (inserted) {
            resp.sendRedirect("login.jsp");
        } else {
            resp.sendRedirect("error.jsp");
        }
    }
}
