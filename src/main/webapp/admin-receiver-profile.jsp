<%@ page import="com.feedforward.dto.User" %>

<%
    User receiver = (User) request.getAttribute("receiver");
    String status = (String) request.getAttribute("status");

    int total = (Integer) request.getAttribute("total");
    int approved = (Integer) request.getAttribute("approved");
    int rejected = (Integer) request.getAttribute("rejected");
    int pending = (Integer) request.getAttribute("pending");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Receiver Profile | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">
<div class="container mt-4">

    <h2 class="text-primary mb-4">Receiver Profile</h2>

    <!-- Receiver Info -->
    <div class="card shadow-sm mb-4">
        <div class="card-header bg-primary text-white">
            Basic Information
        </div>
        <div class="card-body">
            <p><strong>Name:</strong> <%= receiver.getName() %></p>
            <p><strong>Email:</strong> <%= receiver.getEmail() %></p>
            <p><strong>Phone:</strong> <%= receiver.getPhone() %></p>
            <p><strong>Address:</strong> <%= receiver.getAddress() %></p>

            <p><strong>Status:</strong>
                <% if ("approved".equals(status)) { %>
                    <span class="badge bg-success">Approved</span>
                <% } else if ("rejected".equals(status)) { %>
                    <span class="badge bg-danger">Rejected</span>
                <% } else if ("blocked".equals(status)) { %>
                    <span class="badge bg-dark">Blocked</span>
                <% } else { %>
                    <span class="badge bg-warning text-dark">Pending</span>
                <% } %>
            </p>
        </div>
    </div>

    <!-- Stats -->
    <div class="row">
        <div class="col-md-3">
            <div class="card text-center shadow-sm">
                <div class="card-body">
                    <h3><%= total %></h3>
                    <p>Total Requests</p>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center shadow-sm">
                <div class="card-body text-success">
                    <h3><%= approved %></h3>
                    <p>Approved</p>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center shadow-sm">
                <div class="card-body text-danger">
                    <h3><%= rejected %></h3>
                    <p>Rejected</p>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center shadow-sm">
                <div class="card-body text-warning">
                    <h3><%= pending %></h3>
                    <p>Pending</p>
                </div>
            </div>
        </div>
    </div>

    <a href="AdminViewReceiversServlet" class="btn btn-secondary mt-3">Back</a>
</div>
</body>
</html>
