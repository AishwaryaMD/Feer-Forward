<%@ page import="java.util.*" %>
<%@ page import="com.feedforward.dao.FoodDAO" %>
<%@ page import="com.feedforward.dto.Food" %>
<%@ page import="com.feedforward.dto.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equalsIgnoreCase("receiver")) {
        response.sendRedirect("login.jsp");
        return;
    }

    FoodDAO dao = new FoodDAO();
    List<Food> list = dao.getAvailableFood();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Available Food</title>
    <style>
        body {
            font-family: Arial;
            background: #f3f8ff;
            padding: 20px;
        }
        .card {
            background: white;
            padding: 15px;
            margin-bottom: 15px;
            border-radius: 8px;
            box-shadow: 0 0 8px lightgray;
            width: 450px;
        }
        .title {
            font-size: 22px;
            font-weight: bold;
            color: #0077cc;
        }
        .btn {
            background: green;
            color: white;
            padding: 8px 14px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            margin-top: 10px;
        }
        .btn:hover { background: darkgreen; }
    </style>
</head>
<body>

<h2>Hello <%= user.getName() %>, Available Food Near You</h2>

<% if (list.isEmpty()) { %>
    <p>No food posts available right now.</p>
<% } else { %>

    <% for (Food f : list) { %>
        <div class="card">
            <div class="title"><%= f.getTitle() %></div>

            <p><strong>Quantity:</strong> <%= f.getQuantity() %></p>
            <p><strong>Food Type:</strong> <%= f.getFoodType() %></p>
            <p><strong>Description:</strong> <%= f.getDescription() %></p>
            <p><strong>Pickup Address:</strong> <%= f.getPickupAddress() %></p>
            <p><strong>Status:</strong> <%= f.getStatus() %></p>

            <form action="requestFood" method="post">
                <input type="hidden" name="food_id" value="<%= f.getFoodId() %>">
                <button class="btn" type="submit">Request Food</button>
            </form>
        </div>
    <% } %>

<% } %>

</body>
</html>
