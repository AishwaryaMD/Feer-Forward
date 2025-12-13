<%@ page import="java.util.*, com.feedforward.dto.Food" %>

<%
    List<Food> posts = (List<Food>) request.getAttribute("posts");
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Food Posts | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        th, td {
            text-align: center;
            vertical-align: middle;
        }
    </style>
</head>

<body style="background:#f3f7f3">

<div class="container mt-4">

    <h2 class="text-success mb-4">All Food Posts</h2>

    <table class="table table-bordered table-hover">
        <thead class="table-success">
            <tr>
                <th>ID</th>
                <th>Donor Name</th>
                <th>Title</th>
                <th>Description</th>
                <th>Qty</th>
                <th>Type</th>
                <th>Expiry</th>
                <th>Pickup</th>
                <th>Status</th>
            </tr>
        </thead>

        <tbody>
        <% 
            if (posts != null) {
                for (Food f : posts) { 
        %>
            <tr>
                <td><%= f.getFoodId() %></td>
                <td><%= f.getDonorName() %></td>
                <td><%= f.getTitle() %></td>
                <td><%= f.getDescription() %></td>
                <td><%= f.getQuantity() %></td>
                <td><%= f.getFoodType() %></td>
                <td><%= f.getExpiryTime() %></td>
                <td><%= f.getPickupAddress() %></td>
                <td><%= f.getStatus() %></td>
            </tr>
        <% 
                }
            } 
        %>
        </tbody>
    </table>
    
    

    <a href="admin-dashboard.jsp" class="btn btn-secondary">Back</a>
</div>




</body>
</html>
