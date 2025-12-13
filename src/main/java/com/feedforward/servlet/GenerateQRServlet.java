package com.feedforward.servlet;

import com.feedforward.util.TotpUtil;
import com.google.zxing.*;
import com.google.zxing.client.j2se.MatrixToImageWriter;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;

import java.io.*;
import java.util.Base64;

@WebServlet("/generate-qr")
public class GenerateQRServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = (String) req.getSession().getAttribute("USER_EMAIL");
        String secret = (String) req.getSession().getAttribute("TOTP_SECRET");

        String otpAuthURL = TotpUtil.getOtpAuthURL("FeedForward", email, secret);

        ByteArrayOutputStream baos = new ByteArrayOutputStream();

        try {
            BitMatrix matrix = new MultiFormatWriter()
                    .encode(otpAuthURL, BarcodeFormat.QR_CODE, 250, 250);

            MatrixToImageWriter.writeToStream(matrix, "PNG", baos);

        } catch (Exception e) {
            throw new ServletException(e);
        }

        String base64QR = Base64.getEncoder().encodeToString(baos.toByteArray());

        resp.setContentType("text/html");
        PrintWriter out = resp.getWriter();

        out.println("<h2>Scan QR with Google Authenticator</h2>");
        out.println("<img src='data:image/png;base64," + base64QR + "'/><br><br>");

        out.println("<form action='verify-totp' method='post'>");
        out.println("Enter 6-digit OTP: <input type='text' name='code' maxlength='6'/>");
        out.println("<button type='submit'>Verify</button>");
        out.println("</form>");
    }
}
