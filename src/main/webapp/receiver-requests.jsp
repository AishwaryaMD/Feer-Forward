<%@ page import="java.util.*" %>
<%@ page import="com.feedforward.dto.User" %>
<%@ page import="com.feedforward.dto.FoodRequest" %>
<%@ page import="com.feedforward.dao.FoodRequestDAO" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Requests | Feed Forward</title>

    <style>
        body {
            font-family: Poppins, sans-serif;
            margin: 0;
            background: #eef2ff;
            padding: 20px;
        }

        h2 {
            color: #283593;
        }

        .card {
            background: white;
            padding: 18px;
            margin-bottom: 15px;
            border-radius: 10px;
            box-shadow: 0px 2px 6px rgba(0,0,0,0.15);
        }

        .status {
            font-weight: bold;
            padding: 6px 12px;
            border-radius: 8px;
        }

        .pending { background: #ffeb3b; }
        .approved { background: #4caf50; color: white; }
        .rejected { background: #e53935; color: white; }

        .back-btn {
            background: #3949ab;
            padding: 10px 16px;
            color: white;
            text-decoration: none;
            border-radius: 6px;
        }
    </style>
</head>

<body>

<h2>My Food Requests</h2>

<a href="receiver-dashboard.jsp" class="back-btn">⬅ Back to Dashboard</a>
<br><br>

<%
    FoodRequestDAO dao = new FoodRequestDAO();
    List<FoodRequest> reqList = dao.getRequestsByReceiver(user.getId());

    if (reqList.isEmpty()) {
%>
        <p>You have not made any requests yet.</p>
<%
    } else {
        for (FoodRequest r : reqList) {
%>

    <div class="card">
        <h3>Food ID: <%= r.getFoodId() %></h3>
        <p><strong>Requested On:</strong> <%= r.getRequestedAt() %></p>
        <p><strong>Status:</strong>

        <% if (r.getStatus().equalsIgnoreCase("pending")) { %>
            <span class="status pending">Pending</span>

        <% } else if (r.getStatus().equalsIgnoreCase("approved")) { %>
            <span class="status approved">Approved</span>

        <% } else if (r.getStatus().equalsIgnoreCase("rejected")) { %>
            <span class="status rejected">Rejected</span>
        <% } %>

        </p>
    </div>

<%
        }
    }
%>

</body>
</html>
