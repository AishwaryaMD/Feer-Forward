package com.feedforward.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.feedforward.util.Dbconnection;

public class ReportDAO {

    private int getCount(String sql) {
        try (Connection con = Dbconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);

        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }

    public int getTotalDonors() {
        return getCount("SELECT COUNT(*) FROM users WHERE role='donor'");
    }

    public int getTotalReceivers() {
        return getCount("SELECT COUNT(*) FROM users WHERE role='receiver'");
    }

    public int getTotalFoodPosts() {
        return getCount("SELECT COUNT(*) FROM food_posts");
    }

    public int getFoodCountByStatus(String status) {
        try (Connection con = Dbconnection.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT COUNT(*) FROM food_posts WHERE status=?")) {

            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            return rs.next() ? rs.getInt(1) : 0;

        } catch (Exception e) { e.printStackTrace(); }
        return 0;
    }
    public List<String[]> getTopDonors() {
        List<String[]> list = new ArrayList<>();

        String sql =
            "SELECT u.name, COUNT(fp.food_id) AS total " +
            "FROM food_posts fp " +
            "JOIN users u ON fp.donor_id = u.user_id " +
            "GROUP BY u.name " +
            "ORDER BY total DESC " +
            "LIMIT 5";

        try (Connection con = Dbconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                String[] row = new String[2];
                row[0] = rs.getString("name");      // donor name
                row[1] = rs.getString("total");     // donation count
                list.add(row);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<Integer> getWeeklyDonations() {
        List<Integer> list = new ArrayList<>();

        String sql = 
            "SELECT COUNT(*) FROM food_posts " +
            "WHERE posted_at >= DATE_SUB(CURDATE(), INTERVAL 7 DAY) " +
            "GROUP BY DATE(posted_at)";

        try (Connection con = Dbconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(rs.getInt(1));
            }

        } catch (Exception e) { e.printStackTrace(); }

        return list;
    }


}
