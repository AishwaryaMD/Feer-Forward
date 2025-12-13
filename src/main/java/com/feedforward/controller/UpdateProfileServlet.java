package com.feedforward.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

import com.feedforward.dao.UserDAO;
import com.feedforward.dto.User;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String address = req.getParameter("address");
        String password = req.getParameter("password");

        UserDAO dao = new UserDAO();
        boolean status = dao.updateUser(id, name, phone, address, password);

        if (status) {
            // update session user also
            User u = (User) req.getSession().getAttribute("user");
            u.setName(name);
            u.setPhone(phone);
            u.setAddress(address);
            u.setPassword(password);

            resp.sendRedirect("receiver-profile.jsp?updated=1");
        } else {
            resp.sendRedirect("receiver-profile.jsp?error=1");
        }
    }
}
