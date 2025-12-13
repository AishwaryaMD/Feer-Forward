package com.feedforward.controller;


import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.*;
import java.io.IOException;

import com.feedforward.dao.UserDAO;
import com.feedforward.dto.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.loginUser(email, password);

        if (user != null) {

            // store user in session
            HttpSession session = req.getSession();
            session.setAttribute("user", user);

            // ROLE BASED REDIRECTION
   //         String role = user.getRole().trim().toLowerCase();
            String role = (user.getRole() == null) ? "" : user.getRole().trim().toLowerCase();
   
            
            switch (role) {
                case "admin":
                    resp.sendRedirect("admin-dashboard.jsp");
                    break;

                case "donor":
                    resp.sendRedirect("donor-dashboard.jsp");
                    break;

                case "receiver":
                    resp.sendRedirect("receiver-dashboard.jsp");
                    break;

                default:
                    resp.sendRedirect("error.jsp");
            }
        } else {
            // login failed -> back to login
            resp.sendRedirect("login.jsp?error=1");
        }
    }
}
