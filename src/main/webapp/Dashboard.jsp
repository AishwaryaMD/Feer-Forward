<%@ page import="com.feedforward.controller.User" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    User user = (User) session.getAttribute("loggedUser");

    if (user == null) {
        response.sendRedirect("Login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #3c1053, #ad5389);
        color: white;
        margin: 0;
        padding: 0;
    }

    .container {
        width: 60%;
        margin: 70px auto;
        background: rgba(255,255,255,0.1);
        padding: 40px;
        border-radius: 12px;
        backdrop-filter: blur(10px);
        box-shadow: 0 0 15px rgba(0,0,0,0.3);
    }

    h1 {
        text-align: center;
        margin-bottom: 20px;
        font-size: 32px;
    }

    .details {
        font-size: 20px;
        line-height: 35px;
        padding-left: 20px;
    }

    .logout-btn {
        display: block;
        width: 150px;
        margin: 25px auto;
        padding: 10px;
        text-align: center;
        background: #ff4d4d;
        color: white;
        font-size: 18px;
        text-decoration: none;
        border-radius: 8px;
        transition: 0.3s;
    }

    .logout-btn:hover {
        background: #cc0000;
    }
</style>

</head>
<body>

<div class="container">
    <h1>Welcome, <%= user.getName() %> 👋</h1>

    <div class="details">
        <p><strong>Email:</strong> <%= user.getEmail() %></p>
        <p><strong>Phone:</strong> <%= user.getPhone() %></p>
        <p><strong>Role:</strong> <%= user.getRole() %></p>
        <p><strong>Address:</strong> <%= user.getAddress() %></p>
    </div>

    <a href="logout" class="logout-btn">Logout</a>
</div>

</body>
</html>
