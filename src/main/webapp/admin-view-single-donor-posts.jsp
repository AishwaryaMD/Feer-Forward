<%@ page import="java.util.*, com.feedforward.dto.Food" %>

<%
    List<Food> posts = (List<Food>) request.getAttribute("posts");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Donor Posts | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body style="background:#f3f7f3">

<div class="container mt-4">

    <h2 class="text-success mb-4">Posts by Donor</h2>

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
		    <td><%= f.getFoodType() %></td>   <!-- FIXED -->
		    <td><%= f.getExpiryTime() %></td> <!-- FIXED -->
		    <td><%= f.getPickupAddress() %></td>
		    <td><%= f.getStatus() %></td>
		</tr>
				   
            <%
                }
            } else {
            %>
            <tr>
                <td colspan="8" class="text-center text-danger">
                    No posts found for this donor.
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>

    <a href="AdminViewDonorsServlet" class="btn btn-secondary">Back</a>

</div>

</body>
</html>
