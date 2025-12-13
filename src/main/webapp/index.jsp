<!DOCTYPE html>
<html>
<head>
    <title>Feed Forward | Home</title>

    <!-- Bootstrap -->
    <link rel="stylesheet"
          href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>

    <!-- Custom Glass Effect -->
    <style>
        body {
            background: url("https://images.unsplash.com/photo-1504674900247-0877df9cc836") no-repeat center/cover;
            height: 100vh;
            font-family: Arial, sans-serif;
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(12px);
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            color: white;
        }

        h1 {
            font-weight: bold;
        }

        p {
            font-size: 18px;
            margin-top: 15px;
            line-height: 1.6;
        }

        .btn-custom {
            padding: 12px 35px;
            font-size: 18px;
            border-radius: 30px;
        }
    </style>
</head>

<body>

<div class="container d-flex justify-content-center align-items-center" style="height:100vh;">
    <div class="glass-card text-center col-md-6">

        <h1 class="text-warning">Feed Forward</h1>

        <p>
            Every day, tons of leftover food is thrown away while many people sleep hungry.  
            Feed Forward connects food donors with people in need.  
            Share your surplus food and make a meaningful impact.  
            Together, let's reduce waste and spread kindness.
        </p>

        <a href="login.jsp" class="btn btn-primary btn-lg btn-custom m-2">Login</a>
        <a href="register.jsp" class="btn btn-success btn-lg btn-custom m-2">Register</a>
    </div>
</div>

</body>
</html>
