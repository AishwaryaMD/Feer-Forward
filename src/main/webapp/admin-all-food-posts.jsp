<%@ page import="java.util.*, com.feedforward.dto.Food" %>

<%
    List<Food> posts = (List<Food>) request.getAttribute("posts");
%>

<!DOCTYPE html>
<html>
<head>
    <title>All Food Posts | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body style="background:#f3f7f3;">

<div class="container mt-4">

    <h2 class="text-success mb-4">All Food Posts</h2>

    <table class="table table-bordered table-hover">
        <thead class="table-success">
            <tr>
                <th>ID</th>
                <th>Donor</th>
                <th>Title</th>
                <th>Quantity</th>
                <th>Type</th>
                <th>Expiry</th>
                <th>Pickup Address</th>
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
                <td><%= f.getQuantity() %></td>
                <td><%= f.getFoodType() %></td>
                <td><%= f.getExpiryTime() %></td>
                <td><%= f.getPickupAddress() %></td>

                <!-- STATUS + ACTION BUTTONS -->
                <td>
    <!-- Show Current Status -->
    <% String s = f.getStatus(); %>
    <span class="badge 
        <%= s.equals("approved") ? "bg-success" : 
            s.equals("rejected") ? "bg-danger" : 
            s.equals("completed") ? "bg-primary" : "bg-secondary" %>">
        <%= s %>
    </span>
    <br><br>

    <form action="<%= request.getContextPath() %>/UpdateFoodStatus" 
          method="post" class="d-flex gap-1">

        <input type="hidden" name="id" value="<%= f.getFoodId() %>">

        <!-- APPROVE -->
        <button name="status" value="approved" class="btn btn-sm btn-success">
            Approve
        </button>

        <!-- REJECT -->
        <button name="status" value="rejected" class="btn btn-sm btn-danger">
            Reject
        </button>

        <!-- COMPLETED -->
        <button name="status" value="completed" class="btn btn-sm btn-primary">
            Completed
        </button>
    </form>
</td>
                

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
