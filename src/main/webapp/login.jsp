<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login | Feed Forward</title>

    <style>
        /* ----- Full Background Image (No Fade) ----- */
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;

            background: url('https://static.vecteezy.com/system/resources/previews/020/142/834/large_2x/food-waste-concept-isolated-in-an-empty-background-photo.jpg')
                        no-repeat center center fixed;
            background-size: cover;

            height: 100vh;

            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* ----- Login Box ----- */
        .login-box {
            width: 380px;
            padding: 30px 28px;

            background: rgba(255, 255, 255, 0.92);
            border-radius: 16px;

            box-shadow: 0 0 20px rgba(0,0,0,0.25);
            backdrop-filter: blur(6px);

            animation: fadeIn 1s ease;
        }

        @keyframes fadeIn {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        .login-box h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 700;
            color: #1d6b47;
        }

        .login-box input {
            width: 100%;
            padding: 12px;
            margin-top: 12px;

            border-radius: 8px;
            border: 1px solid #ccd5df;

            font-size: 15px;
            transition: 0.2s;
        }

        .login-box input:focus {
            border-color: #28a745;
            box-shadow: 0 0 6px rgba(40,167,69,0.35);
            outline: none;
        }

        .login-box button {
            width: 100%;
            padding: 12px;
            margin-top: 18px;

            background: linear-gradient(90deg, #28a745, #0d8a3d);
            color: #fff;
            border: none;
            border-radius: 8px;

            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        .login-box button:hover {
            background: linear-gradient(90deg, #1f7d37, #0a6d31);
            transform: translateY(-2px);
        }

        .bottom-text {
            text-align: center;
            margin-top: 15px;
            color: #333;
        }

        .bottom-text a {
            color: #0d47a1;
            font-weight: 600;
            text-decoration: none;
        }

        .bottom-text a:hover {
            text-decoration: underline;
        }

    </style>
</head>

<body>

<div class="login-box">

    <h2>Welcome Back</h2>

    <form action="login" method="post">

        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>

        <button type="submit">Login</button>
    </form>

    <div class="bottom-text">
        New here? <a href="register.jsp">Create an account</a>
    </div>

</div>

</body>
</html>
