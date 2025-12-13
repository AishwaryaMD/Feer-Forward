package com.feedforward.dao;

import java.sql.*;

public class ReceiverStatusDAO {

    private final String url = "jdbc:mysql://localhost:3306/feed-forward";
    private final String user = "root";
    private final String pass = "tiger";

    // ✔ Get status of a receiver
    public String getStatus(int receiverId) {
        String sql = "SELECT status FROM receiver_status WHERE receiver_id=?";
        String status = "pending";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, receiverId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                status = rs.getString("status");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ✔ Set status (approve, reject, block, unblock)
    public boolean updateStatus(int receiverId, String status) {

        String sql = "REPLACE INTO receiver_status (receiver_id, status, updated_at) VALUES (?, ?, NOW())";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, receiverId);
            ps.setString(2, status);

            int row = ps.executeUpdate();
            con.close();

            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}
