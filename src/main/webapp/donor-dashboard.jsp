<%@ page import="com.feedforward.dto.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (!user.getRole().equalsIgnoreCase("donor")) {
        response.sendRedirect("error.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Donor Dashboard | Feed Forward</title>

    <style>
        body {
            font-family: "Poppins", sans-serif;
            margin: 0;

            /* ⭐ ONLY CHANGE: Background Image Added ⭐ */
            background: url("https://img.freepik.com/premium-photo/close-up-table-with-bowls-food-white-background-generative-ai_901242-65311.jpg")
                        no-repeat center center fixed;
            background-size: cover;
        }

        /* Navbar */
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

        /* Main container */
        .container {
            padding: 30px;
        }

        .title {
            font-size: 26px;
            font-weight: bold;
            color: #01579b;
        }

        /* Notification messages */
        .success {
            background: #c8e6c9;
            color: #256029;
            padding: 10px;
            border-left: 5px solid #2e7d32;
            margin: 15px 0;
            border-radius: 6px;
            font-weight: bold;
        }

        .error {
            background: #ffcdd2;
            color: #b71c1c;
            padding: 10px;
            border-left: 5px solid #d32f2f;
            margin: 15px 0;
            border-radius: 6px;
            font-weight: bold;
        }

        /* Cards */
        .cards {
            margin-top: 20px;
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
            transform: translateY(-5px);
        }

        .card h3 {
            margin-bottom: 12px;
            color: #0277bd;
            font-size: 22px;
        }

        .card p {
            color: #555;
        }

        .action-btn {
            margin-top: 14px;
            padding: 10px 18px;
            background: #0277bd;
            color: white;
            border-radius: 8px;
            border: none;
            cursor: pointer;
        }

        .action-btn:hover {
            background: #015384;
        }
    </style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">
    <span>Feed Forward | Donor Dashboard</span>

    <form action="logout.jsp">
        <button class="logout-btn">Logout</button>
    </form>
</div>

<!-- MAIN -->
<div class="container">

    <h2 class="title">Welcome, <%= user.getName() %></h2>
    <p>Support the community by sharing leftover food.</p>

    <!-- SUCCESS MESSAGE -->
    <% if (request.getParameter("success") != null) { %>
        <div class="success">✔ Food Post Added Successfully!</div>
    <% } %>

    <!-- ERROR MESSAGE -->
    <% if (request.getParameter("error") != null) { %>
        <div class="error">✘ Failed to Add Food Post. Try Again.</div>
    <% } %>

    <!-- DASHBOARD CARDS -->
    <div class="cards">

        <div class="card">
            <h3>Add Food Post</h3>
            <p>Share leftover food details to help receivers nearby.</p>
            <a href="add-food.jsp">
                <button class="action-btn">Add Food</button>
            </a>
        </div>

        <div class="card">
            <h3>My Food Posts</h3>
            <p>View all the food items you have shared.</p>
            
            <a href="food_posts.jsp">
            <button class="action-btn">View Posts</button>
            </a>
        </div>

        <div class="card">
            <h3>Receiver Requests</h3>
            <p>Check who requested your food items.</p>

            <a href="donor-receiver-requests.jsp">
                <button class="action-btn">View Requests</button>
            </a>
        </div>

    </div>

</div>

</body>
</html>
