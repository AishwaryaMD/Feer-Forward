<%@ page import="java.util.*, com.feedforward.dto.User" %>
<%
    List<User> receivers = (List<User>) request.getAttribute("receivers");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Receivers | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>

<body style="background:#f3f7f3;">
    <div class="container mt-4">

        <h2 class="text-success mb-4">Manage Receivers</h2>

        <table class="table table-bordered table-hover align-middle">
            <thead class="table-success">
                <tr>
                    <th>ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>

            <tbody>
                <% 
                if (receivers != null) {
                    for (User r : receivers) { 
                %>
                
                <tr>
                    <td><%= r.getId() %></td>
                    <td><%= r.getName() %></td>
                    <td><%= r.getEmail() %></td>
                    <td><%= r.getPhone() %></td>
                    <td><%= r.getAddress() %></td>

                    <!-- STATUS BADGE -->
                    <td>
                        <% String st = r.getReceiverStatus(); %>
                        <% if("approved".equals(st)) { %>
                            <span class="badge bg-success">Approved</span>
                        <% } else if("rejected".equals(st)) { %>
                            <span class="badge bg-danger">Rejected</span>
                        <% } else if("blocked".equals(st)) { %>
                            <span class="badge bg-dark">Blocked</span>
                        <% } else { %>
                            <span class="badge bg-warning text-dark">Pending</span>
                        <% } %>
                    </td>

                    <!-- ACTION BUTTONS -->
                    <td>

                        <!-- Approve -->
                        <a href="ApproveReceiverServlet?receiverId=<%= r.getId() %>"
                           class="btn btn-success btn-sm mb-1">
                            Approve
                        </a>

                        <!-- Reject -->
                        <a href="RejectReceiverServlet?receiverId=<%= r.getId() %>"
                           class="btn btn-danger btn-sm mb-1">
                            Reject
                        </a>

                        <!-- Block / Unblock -->
                        <% if("blocked".equals(st)) { %>
                            <a href="UnblockReceiverServlet?receiverId=<%= r.getId() %>"
                               class="btn btn-warning btn-sm mb-1">Unblock</a>
                        <% } else { %>
                            <a href="BlockReceiverServlet?receiverId=<%= r.getId() %>"
                               class="btn btn-dark btn-sm mb-1">Block</a>
                        <% } %>

                        <!-- View Requests -->
                        <a href="AdminViewReceiverRequestsServlet?receiverId=<%= r.getId() %>"
                           class="btn btn-info btn-sm mb-1 text-white">
                            View Requests
                        </a>


                        <!-- Delete -->
                        <a href="DeleteReceiverServlet?receiverId=<%= r.getId() %>" 
                           class="btn btn-danger btn-sm mt-1"
                           onclick="return confirm('Delete this receiver? All requests will also be deleted.')">
                           Delete
                        </a>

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
