package com.feedforward.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.feedforward.dto.User;

public class DonorDAO {

    private final String url = "jdbc:mysql://localhost:3306/feed-forward";
    private final String user = "root";
    private final String pass = "tiger";

    // FETCH ALL DONORS (role = donor)
    public List<User> getAllDonors() {
        List<User> list = new ArrayList<>();

        String sql = "SELECT * FROM users WHERE role = 'donor'";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                User u = new User();
                u.setId(rs.getInt("user_id"));
                u.setName(rs.getString("name"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setAddress(rs.getString("address"));
                u.setRole(rs.getString("role"));

                list.add(u);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }


    // DELETE DONOR BY ID
    public boolean deleteDonor(int id) {

        boolean status = false;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            // 1️⃣ Delete food posts of this donor
            String deletePosts = "DELETE FROM food_posts WHERE donor_id=?";
            PreparedStatement ps2 = con.prepareStatement(deletePosts);
            ps2.setInt(1, id);
            ps2.executeUpdate();

            // 2️⃣ Delete donor from users table
            String sql = "DELETE FROM users WHERE user_id=? AND role='donor'";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            int rows = ps.executeUpdate();
            status = rows > 0;

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

}
