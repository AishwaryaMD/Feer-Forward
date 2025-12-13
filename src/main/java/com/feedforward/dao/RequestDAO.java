package com.feedforward.dao;

import java.sql.*;

public class RequestDAO {

    private final String url = "jdbc:mysql://localhost:3306/feed-forward";
    private final String user = "root";
    private final String pass = "tiger";

    // ----------------------------------------------------
    // 1️⃣ ADD REQUEST
    // ----------------------------------------------------
    public boolean addRequest(int receiverId, int foodId) {

        String sql1 = "INSERT INTO food_requests (food_id, receiver_id, request_status) VALUES (?, ?, 'pending')";
        String sql2 = "UPDATE food_posts SET status='requested' WHERE food_id=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            // Insert request
            PreparedStatement ps1 = con.prepareStatement(sql1);
            ps1.setInt(1, foodId);
            ps1.setInt(2, receiverId);
            ps1.executeUpdate();

            // Update food post status
            PreparedStatement ps2 = con.prepareStatement(sql2);
            ps2.setInt(1, foodId);
            ps2.executeUpdate();

            ps1.close();
            ps2.close();
            con.close();

            return true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ----------------------------------------------------
    // 2️⃣ COUNT TOTAL REQUESTS OF A RECEIVER
    // ----------------------------------------------------
    public int countRequests(int receiverId) {

        String sql = "SELECT COUNT(*) FROM food_requests WHERE receiver_id=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, receiverId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }

    // ----------------------------------------------------
    // 3️⃣ COUNT REQUESTS BY STATUS FOR RECEIVER
    // ----------------------------------------------------
    public int countByStatus(int receiverId, String status) {

        String sql = "SELECT COUNT(*) FROM food_requests WHERE receiver_id=? AND request_status=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, receiverId);
            ps.setString(2, status);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return rs.getInt(1);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return 0;
    }
}
