<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard | Feed Forward</title>

    <style>
        body {
            font-family: "Poppins", sans-serif;
            margin: 0;

            /* 🌟 YOUR BACKGROUND IMAGE */
            background: url('https://img.freepik.com/premium-photo/healthy-food-background-fruits-berries-nuts-cereals_1077884-13006.jpg?w=2000')
                        no-repeat center center fixed;
            background-size: cover;

          
        }

        /* Top Navbar */
        .navbar {
            background: #2e7d32;
            padding: 15px 25px;
            color: white;
            font-size: 22px;
            font-weight: 600;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logout-btn {
            background: #e53935;
            padding: 8px 16px;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: #c62828;
        }

        /* Main Dashboard Layout */
        .container {
            padding: 30px;
        }

        .title {
            font-size: 28px;
            font-weight: 600;
            color: #1b5e20;
        }

        /* Cards */
        .cards {
            margin-top: 25px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 25px;
        }

        .card {
            background: rgba(255, 255, 255, 0.92);
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            transition: 0.3s;
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .card h3 {
            margin: 0;
            color: #2e7d32;
            font-size: 22px;
        }

        .card p {
            margin-top: 10px;
            color: #555;
        }

        /* Buttons inside card */
        .manage-btn {
            margin-top: 15px;
            padding: 8px 14px;
            background: #388e3c;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }

        .manage-btn:hover {
            background: #2e7d32;
        }
    </style>
</head>

<body>

<!-- TOP NAVBAR -->
<div class="navbar">
    <span>Feed Forward | Admin Dashboard</span>
    <form action="logout" method="post">
        <button class="logout-btn">Logout</button>
    </form>
</div>

<!-- MAIN AREA -->
<div class="container">

    <h2 class="title">Welcome Admin 👋</h2>
    <p>Manage users, food posts, and overall donation flow.</p>

    <div class="cards">

        <div class="card">
            <h3>Manage Donors</h3>
            <p>View and manage donor accounts & activity.</p>
            <a href="AdminViewDonorsServlet" class="manage-btn">View Donors</a>
        </div>

        <div class="card">
            <h3>Manage Receivers</h3>
            <p>View receiver list and their requests.</p>
            <a href="AdminViewReceiversServlet" class="manage-btn">View Receivers</a>    
        </div>

       <div class="card">
       <h3>Food Posts</h3>
       <p>Monitor food items shared by donors.</p>
        <a href="AdminFoodPostsServlet" class="manage-btn">View Posts</a>
       </div>
       

        <div class="card">
            <h3>Reports</h3>
            <p>Donation statistics and analytics.</p>
            <a href="AdminReports" class="manage-btn">View Reports</a>
            
        </div>

    </div>

</div>

</body>
</html>
