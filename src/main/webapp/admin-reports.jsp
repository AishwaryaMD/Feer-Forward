<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>Reports | Admin</title>

<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

<link rel="stylesheet"
      href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

<style>
    .chart-box {
        width: 450px;
        height: 350px;
        margin: 0 auto;
    }
    
    
</style>

</head>

<body class="bg-light">

<div class="container mt-4">

    <h2 class="text-success mb-4">Admin Reports</h2>

    <div class="row g-4">

        <div class="col-md-3">
            <div class="card p-3 shadow-sm">
                <h5>Total Donors</h5>
                <h3 class="text-success"><%= request.getAttribute("totalDonors") %></h3>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card p-3 shadow-sm">
                <h5>Total Receivers</h5>
                <h3 class="text-primary"><%= request.getAttribute("totalReceivers") %></h3>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card p-3 shadow-sm">
                <h5>Total Food Posts</h5>
                <h3 class="text-warning"><%= request.getAttribute("totalFoodPosts") %></h3>
            </div>
        </div>
    </div>

    <!-- STATUS TABLE -->
    <h4 class="mt-5 mb-3">Food Posts by Status</h4>

    <table class="table table-bordered">
        <tr class="table-success">
            <th>Status</th>
            <th>Count</th>
        </tr>

        <tr><td>Available</td><td><%= request.getAttribute("available") %></td></tr>
        <tr><td>Approved</td><td><%= request.getAttribute("approved") %></td></tr>
        <tr><td>Pending</td><td><%= request.getAttribute("pending") %></td></tr>
        <tr><td>Rejected</td><td><%= request.getAttribute("rejected") %></td></tr>
        <tr><td>Completed</td><td><%= request.getAttribute("completed") %></td></tr>
    </table>

    <!-- TOP DONORS -->
    <h4 class="mt-5 mb-3">Top Donors</h4>

    <table class="table table-striped shadow-sm">
        <tr class="table-success">
            <th>Name</th>
            <th>Total Donations</th>
        </tr>

        <%
            List<String[]> topDonors = (List<String[]>) request.getAttribute("topDonors");
            if (topDonors != null) {
                for (String[] donor : topDonors) {
        %>
        <tr>
            <td><%= donor[0] %></td>
            <td><%= donor[1] %></td>
        </tr>
        <%      }
            }
        %>
    </table>

    <!-- PIE CHART -->
    <h4 class="mt-5 text-center">Food Status Distribution</h4>
    <div class="chart-box">
        <canvas id="statusChart"></canvas>
    </div>

    <!-- TREND CHART -->
    <h4 class="mt-5 text-center">Food Posts Over Time</h4>
    <div class="chart-box">
        <canvas id="trendChart"></canvas>
    </div>

    <a href="admin-dashboard.jsp" class="btn btn-secondary mt-4">Back</a>

</div>

<script>
    // Values from Servlet
    const available = <%= request.getAttribute("available") %>;
    const approved  = <%= request.getAttribute("approved") %>;
    const pending   = <%= request.getAttribute("pending") %>;
    const rejected  = <%= request.getAttribute("rejected") %>;
    const completed = <%= request.getAttribute("completed") %>;

    // PIE CHART (SMALL SIZE)
    new Chart(document.getElementById('statusChart'), {
        type: 'pie',
        data: {
            labels: ['Available','Approved','Pending','Rejected','Completed'],
            datasets: [{
                data: [available, approved, pending, rejected, completed],
                backgroundColor: ['#4caf50','#2196f3','#ffeb3b','#f44336','#9c27b0']
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false
        }
    });

    // BAR CHART
    new Chart(document.getElementById('trendChart'), {
        type: 'bar',
        data: {
            labels: ['Available','Approved','Pending','Rejected','Completed'],
            datasets: [{
                label: 'Food Count',
                backgroundColor: '#4caf50',
                data: [available, approved, pending, rejected, completed]
            }]
        },
        options: {
            responsive: true,
            maintainAspectRatio: false
        }
    });
</script>

</body>
</html>
