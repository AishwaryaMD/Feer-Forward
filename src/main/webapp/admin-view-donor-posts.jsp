<%@ page import="java.util.*, com.feedforward.dto.Food" %>
<%
    List<Food> posts = (List<Food>) request.getAttribute("posts");
    Integer donorId = (Integer) request.getAttribute("donorId");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Food Posts by Donor</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <style>
      .badge-status { background:#c8e6c9; color:#2e7d32; border-radius:8px; padding:6px 10px; }
    </style>
</head>
<body style="background:#f3f7f3; padding:20px;">
    <div class="container">
        <h2>Food Posts by Donor ID: <%= donorId %></h2>
        <a href="AdminViewDonorsServlet" class="btn btn-secondary mb-3">Back to Donors</a>

        <table class="table table-bordered table-hover">
            <thead class="table-success">
                <tr>
                    <th>ID</th>
                    <th>Title</th>
                    <th>Description</th>
                    <th>Quantity</th>
                    <th>Type</th>
                    <th>Expiry</th>
                    <th>Pickup Address</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (posts != null && !posts.isEmpty()) {
                        for (Food f : posts) {
                %>
                <tr>
                    <td><%= f.getFoodId() %></td>
                    <td><%= f.getTitle() %></td>
                    <td><%= f.getDescription() %></td>
                    <td><%= f.getQuantity() %></td>
                    <td><%= f.getFoodType() %></td>
                    <td><%= f.getExpiryTime() %></td>
                    <td><%= f.getPickupAddress() %></td>
                    <td><span class="badge-status"><%= f.getStatus() == null ? "Unknown" : f.getStatus() %></span></td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="8">No posts found for this donor.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
