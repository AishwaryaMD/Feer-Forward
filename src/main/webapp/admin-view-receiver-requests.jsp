<%@ page import="java.util.*, com.feedforward.dto.FoodRequest" %>

<%
    List<FoodRequest> requests = (List<FoodRequest>) request.getAttribute("requests");
    int receiverId = (Integer) request.getAttribute("receiverId");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Receiver Requests | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">
<div class="container mt-4">

    <h2 class="text-success mb-4">Receiver Requests</h2>

    <table class="table table-bordered table-hover align-middle">
        <thead class="table-success">
        <tr>
            <th>Request ID</th>
            <th>Food ID</th>
            <th>Status</th>
            <th>Requested At</th>
        </tr>
        </thead>

        <tbody>
        <% 
            if (requests != null && !requests.isEmpty()) {
                for (FoodRequest fr : requests) {
        %>
        <tr>
            <td><%= fr.getRequestId() %></td>
            <td><%= fr.getFoodId() %></td>
            <td>
                <% String st = fr.getStatus(); %>

                <% if ("approved".equals(st)) { %>
                    <span class="badge bg-success">Approved</span>
                <% } else if ("rejected".equals(st)) { %>
                    <span class="badge bg-danger">Rejected</span>
                <% } else { %>
                    <span class="badge bg-warning text-dark">Pending</span>
                <% } %>
            </td>
            <td><%= fr.getRequestedAt() %></td>
        </tr>
        <%
                }
            } else {
        %>
        <tr>
            <td colspan="4" class="text-center text-muted">No requests found.</td>
        </tr>
        <% } %>
        </tbody>
    </table>

    <a href="AdminViewReceiversServlet" class="btn btn-secondary">Back</a>
</div>
</body>
</html>
