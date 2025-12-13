<%@ page import="com.feedforward.dto.User" %> 
<%
    User user = (User) session.getAttribute("user");

    if (user == null || !user.getRole().equalsIgnoreCase("donor")) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Food Post</title>

    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;

            background: url('https://img.freepik.com/premium-photo/healthy-food-variation-with-copy-space-empty-background_944892-519.jpg?w=2000')
                        no-repeat center center fixed;
            background-size: cover;

            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }

        .form-box {
            width: 450px;
            background: rgba(255, 255, 255, 0.88);
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 0 20px rgba(0,0,0,0.25);
            backdrop-filter: blur(4px);
            animation: fadeIn 0.8s ease;
        }

        @keyframes fadeIn {
            from { transform: translateY(20px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        h2 {
            text-align: center;
            margin-bottom: 15px;
            color: #2e7d32;
            font-weight: 700;
        }

        input, textarea, select {
            width: 100%;
            padding: 12px;
            margin-top: 12px;

            border-radius: 8px;
            border: 1px solid #bbb;
            font-size: 15px;
            transition: 0.2s;
            background: rgba(255, 255, 255, 0.9);
        }

        input:focus, textarea:focus, select:focus {
            border-color: #2e7d32;
            box-shadow: 0 0 6px rgba(46,125,50,0.3);
            outline: none;
        }

        button {
            width: 100%;
            padding: 12px;
            margin-top: 18px;

            border: none;
            border-radius: 8px;

            background: linear-gradient(90deg, #2e7d32, #1b5e20);
            color: white;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;

            transition: 0.3s;
        }

        button:hover {
            background: linear-gradient(90deg, #1b5e20, #0d3c15);
            transform: translateY(-2px);
        }
    </style>
</head>
<body>

<div class="form-box">

    <h2>Add Food Post</h2>

    <form action="addFood" method="post">

        <input type="text" name="title" placeholder="Food Title" required>

        <textarea name="description" placeholder="Description" rows="3" required></textarea>

        <input type="text" name="quantity" placeholder="Quantity (e.g., 3 plates)" required>

        <select name="food_type">
            <option value="Veg">Veg</option>
            <option value="Non-Veg">Non-Veg</option>
        </select>

        <input type="datetime-local" name="expiry_time" required>

        <textarea name="pickup_address" placeholder="Pickup Address" rows="3" required></textarea>

        <button type="submit">Post Food</button>
    </form>

</div>

</body>
</html>
