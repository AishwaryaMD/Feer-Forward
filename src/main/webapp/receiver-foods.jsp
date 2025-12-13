<%@ page import="java.util.*" %>
<%@ page import="com.feedforward.dto.User" %>
<%@ page import="com.feedforward.dto.Food" %>
<%@ page import="com.feedforward.dao.FoodDAO" %>

<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (!user.getRole().equalsIgnoreCase("receiver")) {
        response.sendRedirect("error.jsp");
        return;
    }

    FoodDAO dao = new FoodDAO();
    List<Food> list = dao.getAllAvailableFood();
%>

<!DOCTYPE html>
<html>
<head><title>Available Food</title></head>
<body>
<h2>Available Food</h2>

<% if (list.isEmpty()) { %>
  <p>No food available right now.</p>
<% } else { %>
  <% for (Food f : list) { %>
    <div style="border:1px solid #ccc;padding:12px;margin-bottom:12px;">
      <h3><%= f.getTitle() %></h3>
      <p><strong>Quantity:</strong> <%= f.getQuantity() %></p>
      <p><strong>Pickup:</strong> <%= f.getPickupAddress() %></p>

     <form action="requestFood" method="post">
    <input type="hidden" name="foodId" value="<%= f.getFoodId() %>">
    <button class="btn">Request This Food</button>
</form>
     
    </div>
  <% } %>
<% } %>

</body>
</html>
