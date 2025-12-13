<%@ page import="java.util.*" %>
<%@ page import="com.feedforward.dto.User" %>
<%@ page import="com.feedforward.dto.Food" %>
<%@ page import="com.feedforward.dao.FoodDAO" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equalsIgnoreCase("receiver")) {
        response.sendRedirect("login.jsp");
        return;
    }

    FoodDAO dao = new FoodDAO();
    List<Food> list = dao.getAllAvailableFood();   // NEW DAO METHOD
%>

<!DOCTYPE html>
<html>
<head>
    <title>Available Food | Feed Forward</title>
    <style>
        body {
            font-family: Poppins, Arial;
            background: #eef3ff;
            padding: 25px;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 18px;
            box-shadow: 0px 3px 10px rgba(0,0,0,0.15);
        }

        .title {
            font-size: 22px;
            color: #3949ab;
            font-weight: bold;
        }

        .request-btn {
            background: #3949ab;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 6px;
            margin-top: 10px;
            cursor: pointer;
        }
        .request-btn:hover {
            background: #283593;
        }
    </style>
</head>

<body>

<h2>Available Food</h2>

<% if (list.isEmpty()) { %>
    <p>No food posts available right now.</p>
<% } else { %>

    <% for (Food f : list) { %>
        <div class="card">
            <div class="title"><%= f.getTitle() %></div>
            <p><strong>Quantity:</strong> <%= f.getQuantity() %></p>
            <p><strong>Type:</strong> <%= f.getFoodType() %></p>
            <p><strong>Pickup Address:</strong> <%= f.getPickupAddress() %></p>
            <p><strong>Posted By Donor ID:</strong> <%= f.getDonorId() %></p>

            <form action="requestFood" method="post">
                <input type="hidden" name="foodId" value="<%= f.getFoodId() %>">
                <button type="submit" class="request-btn">Request This Food</button>
            </form>
        </div>
    <% } %>

<% } %>

</body>
</html>
