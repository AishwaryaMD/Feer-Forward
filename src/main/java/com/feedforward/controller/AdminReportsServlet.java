package com.feedforward.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

import com.feedforward.dao.ReportDAO;

@WebServlet("/AdminReports")
public class AdminReportsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        ReportDAO dao = new ReportDAO();

        req.setAttribute("totalDonors", dao.getTotalDonors());
        req.setAttribute("totalReceivers", dao.getTotalReceivers());
        req.setAttribute("totalFoodPosts", dao.getTotalFoodPosts());

        req.setAttribute("available", dao.getFoodCountByStatus("available"));
        req.setAttribute("approved", dao.getFoodCountByStatus("approved"));
        req.setAttribute("pending", dao.getFoodCountByStatus("pending"));
        req.setAttribute("rejected", dao.getFoodCountByStatus("rejected"));
        req.setAttribute("completed", dao.getFoodCountByStatus("completed"));
        req.setAttribute("topDonors", dao.getTopDonors());
        req.getRequestDispatcher("admin-reports.jsp").forward(req, resp);
        
    }

}
