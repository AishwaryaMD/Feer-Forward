<%@ page import="com.feedforward.dto.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (!user.getRole().equalsIgnoreCase("receiver")) {
        response.sendRedirect("error.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Receiver Dashboard | Feed Forward</title>

    <style>
    
      body {
            font-family: "Poppins", sans-serif;
            margin: 0;

            /* ⭐ ONLY CHANGE: Background Image Added ⭐ */
            background: url("https://img.freepik.com/premium-photo/close-up-table-with-bowls-food-white-background-generative-ai_901242-65311.jpg")
                        no-repeat center center fixed;
            background-size: cover;
        }
    
        .navbar {
            background: #0277bd;
            padding: 15px 25px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            font-size: 22px;
            font-weight: 600;
        }

        .logout-btn {
            background: #c62828;
            padding: 8px 16px;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .logout-btn:hover {
            background: #8e0000;
        }

        .container {
            padding: 30px;
        }

        .title {
            font-size: 26px;
            font-weight: bold;
            color: #283593;
        }

        .cards {
            margin-top: 25px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 25px;
        }

        .card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.12);
            transition: 0.3s;
            text-align: center;
        }

        .card:hover {
            transform: translateY(-6px);
        }

        .card h3 {
            color:  #0277bd;
            font-size: 22px;
            margin-bottom: 12px;
        }

        .card p {
            color: #666;
            margin-bottom: 12px;
        }

        .action-btn {
            padding: 10px 18px;
            background: #3949ab;
            color: white;
            border-radius: 8px;
            border: none;
            cursor: pointer;
            text-decoration: none;
        }

        .action-btn:hover {
            background: #283593;
        }

        .card a {
            text-decoration: none;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <span>Feed Forward | Receiver Dashboard</span>

    <form action="logout.jsp">
        <button class="logout-btn">Logout</button>
    </form>
</div>

<!-- MAIN CONTENT -->
<div class="container">
    <h2 class="title">Welcome, <%= user.getName() %></h2>
    <p>Request food from donors and help reduce food waste.</p>

    <div class="cards">

        <!-- Browse Food -->
        <div class="card">
            <h3>View Available Food</h3>
            <p>Explore fresh leftover food shared by donors nearby.</p>
          <a href="available-food.jsp">
          <button class="action-btn">Browse Food</button>
          </a>
          
           
        </div>

        <!-- View Requests -->
        <div class="card">
            <h3>My Requests</h3>
            <p>Track your submitted food requests.</p>
            <a href="my-requests.jsp">
                <button class="action-btn">View Requests</button>
            </a>
        </div>

        <!-- Edit Profile -->
        <div class="card">
            <h3>Profile</h3>
            <p>Update your personal information anytime.</p>
            <a href="receiver-profile.jsp">
            <button class="action-btn">Edit Profile</button>
            </a>
            
        </div>

    </div>

</div>

</body>
</html>
