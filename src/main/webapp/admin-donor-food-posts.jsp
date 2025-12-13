<!DOCTYPE html>
<html>
<head>
    <title>Donor's Food Posts | Admin</title>

    <style>
        body {
            font-family: Poppins, sans-serif;
            background: #f4f9f4;
            padding: 20px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background: white;
        }
        th {
            background: #2e7d32;
            color: white;
            padding: 10px;
        }
        td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }
    </style>
</head>

<body>

<h2>Food Posts by Donor</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Title</th>
        <th>Description</th>
        <th>Qty</th>
        <th>Type</th>
        <th>Expiry</th>
        <th>Pickup</th>
        <th>Status</th>
    </tr>

    <c:forEach var="f" items="${posts}">
        <tr>
            <td>${f.id}</td>
            <td>${f.title}</td>
            <td>${f.description}</td>
            <td>${f.quantity}</td>
            <td>${f.type}</td>
            <td>${f.expiry}</td>
            <td>${f.pickupAddress}</td>
            <td>${f.status}</td>
        </tr>
    </c:forEach>
</table>

</body>
</html>
