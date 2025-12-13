<!DOCTYPE html>
<html>
<head>
    <title>Register | Feed Forward</title>

    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/bootstrap/5.3.0/css/bootstrap.min.css"/>

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', Arial, sans-serif;

            /*  sharp/non-faded food background image */
            background: url('https://img.freepik.com/premium-photo/mix-vegetables-food-isolated-grey-background_429553-174.jpg?w=2000')
                        no-repeat center center fixed;
            background-size: cover;
        }

        /* Center form vertically & horizontally */
        .container-box {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }

        /* Form card */
        .register-box {
            width: 380px;
            background: rgba(255, 255, 255, 0.95);  /* visible, but clean */
            padding: 30px 25px;
            border-radius: 14px;
            box-shadow: 0px 8px 24px rgba(0, 0, 0, 0.25);
            animation: fadeIn 0.6s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
            font-weight: 700;
            color: #1b5e20;   /* rich green */
        }

        .form-control {
            height: 44px;
            border-radius: 8px;
        }

        textarea.form-control {
            height: auto;
        }

        button {
            width: 100%;
            height: 44px;
            border: none;
            background: #2e7d32;
            color: white;
            font-size: 16px;
            border-radius: 8px;
            margin-top: 10px;
            transition: 0.3s;
        }

        button:hover {
            background: #1b5e20;
        }

        .bottom-text {
            text-align: center;
            margin-top: 15px;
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

<div class="container-box">
    <div class="register-box">

        <h2>Create Account</h2>

        <form action="register" method="post">

            <input type="text" name="name" class="form-control mb-3"
                   placeholder="Full Name" required>

            <input type="email" name="email" class="form-control mb-3"
                   placeholder="Email" required>

            <input type="text" name="phone" class="form-control mb-3"
                   placeholder="Phone Number" required>

            <input type="password" name="password" class="form-control mb-3"
                   placeholder="Password" required>

            <textarea name="address" class="form-control mb-3"
                      placeholder="Address" rows="2"></textarea>

            <select name="role" class="form-control mb-3">
                <option value="receiver">Receiver</option>
                <option value="donor">Donor</option>
                <option value="admin">Admin</option>
            </select>

            <button type="submit">Register</button>
        </form>

        <div class="bottom-text">
            Already have an account? <a href="login.jsp">Login</a>
        </div>

    </div>
</div>

</body>
</html>
