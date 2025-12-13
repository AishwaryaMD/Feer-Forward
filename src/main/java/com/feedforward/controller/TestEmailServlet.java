package com.feedforward.controller;



import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.feedforward.util.EmailUtil;

@WebServlet("/TestEmail")
public class TestEmailServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        boolean sent = EmailUtil.sendEmail(
                "your-test-email@gmail.com",        // receiver email
                "FeedForward Email Test",           // email subject
                "This is a test email from Feed Forward project!"  // email body
        );

        if (sent) {
            resp.getWriter().write("✔ Email Sent Successfully!");
        } else {
            resp.getWriter().write("❌ Email Sending Failed!");
        }
    }
}
