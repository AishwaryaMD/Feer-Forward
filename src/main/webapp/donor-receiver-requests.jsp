<%@ page import="java.util.*" %>
<%@ page import="com.feedforward.dto.User" %>
<%@ page import="com.feedforward.dto.FoodRequest" %>
<%@ page import="com.feedforward.dao.FoodRequestDAO" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equals("donor")) {
        response.sendRedirect("login.jsp");
        return;
    }

    FoodRequestDAO dao = new FoodRequestDAO();
    List<FoodRequest> list = dao.getRequestsForDonor(user.getId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>Receiver Requests</title>
    <style>
        body { font-family: Poppins; padding: 20px; background: #eef2ff; }
        .card {
            background: white; padding: 18px;
            margin-bottom: 15px; border-radius: 10px;
            box-shadow: 0px 2px 5px rgba(0,0,0,0.15);
        }
    </style>
</head>

<body>

<h2>Receiver Requests for Your Food Posts</h2>

<% if (list.isEmpty()) { %>
    <p>No one has requested your food items yet.</p>
<% } else { 
    for (FoodRequest r : list) {
%>

    <div class="card">
        <h3><%= r.getFoodTitle() %></h3>
        <p><strong>Food ID:</strong> <%= r.getFoodId() %></p>
        <p><strong>Receiver ID:</strong> <%= r.getReceiverId() %></p>
        <p><strong>Status:</strong> <%= r.getStatus() %></p>
        <p><strong>Requested At:</strong> <%= r.getRequestedAt() %></p>
    </div>

<% } } %>

</body>
</html>
