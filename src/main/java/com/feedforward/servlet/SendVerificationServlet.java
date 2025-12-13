package com.feedforward.servlet;

import com.feedforward.util.EmailUtil;
import com.feedforward.util.TotpUtil;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/send-verification")
public class SendVerificationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");

        // Generate TOTP secret
        String secret = TotpUtil.generateSecret();

        // Save in session (or DB)
        req.getSession().setAttribute("TOTP_SECRET", secret);
        req.getSession().setAttribute("USER_EMAIL", email);

        // Create verification link
        String link = "http://localhost:8080/Feed-Forward/generate-qr?account=" + email;

        // Email content
        String subject = "FeedForward Email Verification";
        String message = "Hello,\n\nClick the link below to verify your email:\n" + link;

        EmailUtil.sendEmail(email, subject, message);

        resp.setContentType("text/html");
        resp.getWriter().println("Verification email sent! Please check your inbox.");
    }
}
