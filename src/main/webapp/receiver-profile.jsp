<%@ page import="com.feedforward.dto.User" %>

<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equalsIgnoreCase("receiver")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Profile | Feed Forward</title>

    <style>
body {
    font-family: Poppins, sans-serif;

    /* Full-Screen Background */
    background: url('https://wallpaperaccess.com/full/9109151.jpg
    ')
                no-repeat center center fixed;
    background-size: cover;

    padding: 30px;
}

        .container {
            background: white;
            width: 450px;
            padding: 25px;
            margin: auto;
            border-radius: 12px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.15);
        }

        h2 {
            text-align: center;
            color: #3949ab;
            margin-bottom: 20px;
        }

        label {
            font-weight: bold;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 6px;
            margin-bottom: 15px;
            border: 1px solid #aaa;
            border-radius: 6px;
        }

        button {
            background: #3949ab;
            padding: 10px 20px;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
            font-size: 16px;
        }

        button:hover {
            background: #283593;
        }

        .msg {
            padding: 10px;
            background: #c8e6c9;
            border-left: 5px solid #2e7d32;
            color: #1b5e20;
            margin-bottom: 20px;
            font-weight: bold;
        }
         
    </style>
</head>

<body>

<div class="container">

    <h2>My Profile</h2>

    <% if (request.getParameter("updated") != null) { %>
        <div class="msg">✔ Profile Updated Successfully!</div>
    <% } %>

    <form action="updateProfile" method="post">

        <label>Name</label>
        <input type="text" name="name" value="<%= user.getName() %>" required>

        <label>Phone</label>
        <input type="text" name="phone" value="<%= user.getPhone() %>" required>

        <label>Address</label>
        <textarea name="address" required><%= user.getAddress() %></textarea>

        <label>Password</label>
        <input type="password" name="password" value="<%= user.getPassword() %>" required>

        <input type="hidden" name="id" value="<%= user.getId() %>">

        <button type="submit">Update Profile</button>
    </form>

</div>

</body>
</html>
