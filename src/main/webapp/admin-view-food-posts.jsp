<%@ page import="java.util.List" %>
<%@ page import="com.feedforward.dto.Food" %>

<!DOCTYPE html>
<html>
<head>
    <title>Food Posts | Admin</title>

    <style>
        body {
            font-family: Poppins, sans-serif;
            background: #f0f5f0;
            padding: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 12px;
            border-bottom: 1px solid #ddd;
        }

        th {
            background: #2e7d32;
            color: white;
        }

        .status {
            font-weight: bold;
            padding: 6px 10px;
            border-radius: 6px;
            text-transform: capitalize;
        }

        .available { background: #c8e6c9; color: #1b5e20; }
        .requested { background: #ffe0b2; color: #e65100; }
        .completed { background: #bbdefb; color: #0d47a1; }
    </style>
</head>

<body>

<h2>All Food Posts</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Donor ID</th>
        <th>Title</th>
        <th>Description</th>
        <th>Quantity</th>
        <th>Type</th>
        <th>Expiry</th>
        <th>Pickup Address</th>
        <th>Status</th>
    </tr>

    <%
        List<Food> posts = (List<Food>) request.getAttribute("posts");

        if (posts != null) {
            for (Food f : posts) {
    %>
        <tr>
            <td><%= f.getFoodId() %></td>
            <td><%= f.getDonorId() %></td>
            <td><%= f.getTitle() %></td>
            <td><%= f.getDescription() %></td>
            <td><%= f.getQuantity() %></td>
            <td><%= f.getFoodType() %></td>
            <td><%= f.getExpiryTime() %></td>
            <td><%= f.getPickupAddress() %></td>
            <td>
                <span class="status <%= f.getStatus() %>">
                    <%= f.getStatus() %>
                </span>
            </td>
        </tr>
    <%
            }
        }
    %>

</table>

</body>
</html>
