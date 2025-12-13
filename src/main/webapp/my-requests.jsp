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

    FoodRequestDAO dao = new FoodRequestDAO();
    List<FoodRequest> list = dao.getRequestsByReceiver(user.getId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Requests | Feed Forward</title>

    <style>
        body {
            font-family: Poppins, Arial;
            background: #f0f7ff;
            padding: 20px;
        }

        .title {
            font-size: 28px;
            color: #1a237e;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .card {
            background: white;
            padding: 18px;
            margin-bottom: 15px;
            border-radius: 10px;
            box-shadow: 0px 3px 8px rgba(0,0,0,0.15);
        }

        .food-title {
            font-size: 20px;
            font-weight: 600;
            color: #3949ab;
        }

        .status {
            font-weight: bold;
            padding: 5px 12px;
            border-radius: 5px;
        }

        .pending { background: #ffecb3; color: #ff6f00; }
        .approved { background: #c8e6c9; color: #1b5e20; }
        .rejected { background: #ffcdd2; color: #b71c1c; }
    </style>
</head>

<body>

<h2 class="title">My Food Requests</h2>

<% if (list.isEmpty()) { %>
    <p>You haven't requested any food items yet.</p>
<% } else { %>

    <% for (FoodRequest r : list) { %>

        <div class="card">

            <div class="food-title">Food ID: <%= r.getFoodId() %></div>

            <p><strong>Requested On:</strong> <%= r.getRequestedAt() != null ? r.getRequestedAt().toString() : "N/A" %>
            </p>

            <%
                String statusClass = "";
                if (r.getStatus().equals("pending")) statusClass = "pending";
                else if (r.getStatus().equals("approved")) statusClass = "approved";
                else statusClass = "rejected";
            %>
            

            <p>
                <strong>Status:</strong>
                <span class="status <%= statusClass %>"><%= r.getStatus() %></span>
            </p>

        </div>

    <% } %>

<% } %>

</body>
</html>
