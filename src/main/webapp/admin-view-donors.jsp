<%@ page import="java.util.*, com.feedforward.dto.User" %>

<%
    List<User> donors = (List<User>) request.getAttribute("donors");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Manage Donors | Admin</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f3f7f3;
            font-family: Poppins, sans-serif;
        }

        table th, table td {
            text-align: center;
            vertical-align: middle;
        }

        table {
            width: 100%;
            background: white;
        }

        .btn-sm {
            padding: 4px 12px;
            font-size: 13px;
        }

        .col-address {
            max-width: 250px; 
            white-space: normal;   
            word-wrap: break-word; 
        }
    </style>
</head>

<body>
    <div class="container mt-4">

        <h2 class="text-success mb-4">Manage Donors</h2>

        <table class="table table-bordered table-hover">
            <thead class="table-success">
                <tr>
                    <th>User ID</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th class="col-address">Address</th>
                    <th>Posts</th>
                    <th>Delete</th>
                </tr>
            </thead>

            <tbody>
                <%
                if (donors != null) {
                    for (User d : donors) {
                %>
                <tr>
                    <td><%= d.getId() %></td>
                    <td><%= d.getName() %></td>
                    <td><%= d.getEmail() %></td>
                    <td><%= d.getPhone() %></td>

                    <!-- WRAPPED ADDRESS COLUMN FIX -->
                    <td class="col-address"><%= d.getAddress() %></td>

                    <!-- VIEW POSTS BUTTON -->
                    <td>
        <a href="AdminViewSingleDonorPostsServlet?donorId=<%= d.getId() %>"
           class="btn btn-success btn-sm">View Posts</a>
    </td>

                    <!-- DELETE BUTTON -->
                    <td>
                        <a href="DeleteDonorServlet?donorId=<%= d.getId() %>"
                           class="btn btn-danger btn-sm"
                           onclick="return confirm('Delete this donor?');">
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
