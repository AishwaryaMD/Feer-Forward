<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Error</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f8d7da;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .error-box {
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            border-left: 6px solid #dc3545;
            box-shadow: 0px 0px 10px rgba(0,0,0,0.2);
            text-align: center;
        }
        h2 {
            color: #dc3545;
            margin-bottom: 10px;
        }
        p {
            margin-bottom: 20px;
            font-size: 16px;
        }
        a {
            padding: 10px 20px;
            background-color: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        a:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>

<div class="error-box">
    <h2>Registration Failed!</h2>
    <p>Something went wrong while processing your request.</p>
    <a href="register.jsp">Try Again</a>
</div>

</body>
</html>
