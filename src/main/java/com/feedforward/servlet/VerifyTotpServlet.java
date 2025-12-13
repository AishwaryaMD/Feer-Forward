package com.feedforward.servlet;

import com.feedforward.util.TotpVerifier;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/verify-totp")
public class VerifyTotpServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String codeStr = req.getParameter("code");
        int code = Integer.parseInt(codeStr);

        String secret = (String) req.getSession().getAttribute("TOTP_SECRET");

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        try {
            boolean valid = TotpVerifier.verify(secret, code);

            if (valid) {
                out.println("<h2>Verification Successful 🎉</h2>");
            } else {
                out.println("<h2>Invalid OTP ❌</h2>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            out.println("Error verifying OTP.");
        }
    }
}
