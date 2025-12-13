package com.feedforward.dao;



import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.feedforward.dto.FoodRequest;

public class FoodRequestDAO {

    private final String url = "jdbc:mysql://localhost:3306/feed-forward";
    private final String user = "root";
    private final String pass = "tiger";

    // ----------------------------------------------------
    // 1️⃣ ADD A FOOD REQUEST
    // ----------------------------------------------------
    public boolean addRequest(int foodId, int receiverId) {

        String sql = "INSERT INTO food_requests (food_id, receiver_id, status) VALUES (?, ?, 'pending')";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, foodId);
            ps.setInt(2, receiverId);

            int row = ps.executeUpdate();

            con.close();
            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ----------------------------------------------------
    // 2️⃣ GET ALL REQUESTS BY RECEIVER
    // ----------------------------------------------------
    public List<FoodRequest> getRequestsByReceiver(int receiverId) {

        List<FoodRequest> list = new ArrayList<>();

        String sql = "SELECT * FROM food_requests WHERE receiver_id = ? ORDER BY requested_at DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, receiverId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                FoodRequest fr = new FoodRequest();

                fr.setRequestId(rs.getInt("request_id"));
                fr.setFoodId(rs.getInt("food_id"));
                fr.setReceiverId(rs.getInt("receiver_id"));
                fr.setStatus(rs.getString("status"));
                fr.setRequestedAt(rs.getTimestamp("requested_at"));


                list.add(fr);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ----------------------------------------------------
    // 3️⃣ GET REQUESTS FOR A SPECIFIC FOOD POST (For Donor)
    // ----------------------------------------------------
    public List<FoodRequest> getRequestsByFood(int foodId) {

        List<FoodRequest> list = new ArrayList<>();

        String sql = "SELECT * FROM food_requests WHERE food_id = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, foodId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                FoodRequest fr = new FoodRequest();

                fr.setRequestId(rs.getInt("request_id"));
                fr.setFoodId(rs.getInt("food_id"));
                fr.setReceiverId(rs.getInt("receiver_id"));
                fr.setStatus(rs.getString("status"));
                fr.setRequestedAt(rs.getTimestamp("requested_at"));

                list.add(fr);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    // ----------------------------------------------------
    // 4️⃣ UPDATE REQUEST STATUS (pending → approved/rejected)
    // ----------------------------------------------------
    public boolean updateStatus(int requestId, String status) {

        String sql = "UPDATE food_requests SET status = ? WHERE request_id = ?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, status);
            ps.setInt(2, requestId);

            int row = ps.executeUpdate();

            con.close();
            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    public List<FoodRequest> getRequestsForDonor(int donorId) {
        List<FoodRequest> list = new ArrayList<>();

        String sql = "SELECT fr.*, f.title " +
                "FROM food_requests fr " +
                "JOIN food_posts f ON fr.food_id = f.food_id " +
                "WHERE f.donor_id = ? " +
                "ORDER BY fr.requested_at DESC";


        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                FoodRequest fr = new FoodRequest();

                fr.setRequestId(rs.getInt("request_id"));
                fr.setFoodId(rs.getInt("food_id"));
                fr.setReceiverId(rs.getInt("receiver_id"));
                fr.setStatus(rs.getString("status"));

                // FIXED TIMESTAMP ISSUE
                fr.setRequestedAt(rs.getTimestamp("requested_at"));

                // Donor needs food title also
                fr.setFoodTitle(rs.getString("title"));

                list.add(fr);
            }

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

}
