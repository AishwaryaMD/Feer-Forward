<%@ page import="java.util.*" %>
<%@ page import="com.feedforward.dto.User" %>
<%@ page import="com.feedforward.dto.Food" %>
<%@ page import="com.feedforward.dao.FoodDAO" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    FoodDAO dao = new FoodDAO();
    List<Food> list = dao.getFoodByDonor(user.getId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Food Posts</title>
    <style>
        body { font-family: Arial; background: #f0f7ff; padding: 20px; }

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 15px;
            box-shadow: 0px 2px 5px rgba(0,0,0,0.2);
        }

        .title { font-size: 20px; font-weight: bold; color: #0055aa; }
        .status { font-weight: bold; color: green; }
    </style>
</head>

<body>

<h2>My Food Posts</h2>

<% if (list.isEmpty()) { %>
    <p>You have not posted any food items yet.</p>
<% } else { %>

    <% for (Food f : list) { %>
        <div class="card">
            <div class="title"><%= f.getTitle() %></div>
            <p><strong>Quantity:</strong> <%= f.getQuantity() %></p>
            <p><strong>Type:</strong> <%= f.getFoodType() %></p>
            <p><strong>Pickup:</strong> <%= f.getPickupAddress() %>
            <p><strong>Status:</strong> <span class="status"><%= f.getStatus() %></span></p>
        </div>
    <% } %>

<% } %>

</body>
</html>
