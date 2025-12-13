package com.feedforward.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;


import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.feedforward.dto.Food;
import com.feedforward.util.Dbconnection;

public class FoodDAO {

    private final String url = "jdbc:mysql://localhost:3306/feed-forward";
    private final String user = "root";
    private final String pass = "tiger";

    // ✔ ADD FOOD POST
    public boolean addFood(int donorId, String title, String desc, String qty,
                           String type, String expiry, String address) {

        String sql = "INSERT INTO food_posts (donor_id, title, description, quantity, food_type, expiry_time, pickup_address) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, donorId);
            ps.setString(2, title);
            ps.setString(3, desc);
            ps.setString(4, qty);
            ps.setString(5, type);
            ps.setString(6, expiry);
            ps.setString(7, address);

            int row = ps.executeUpdate();

            ps.close();
            con.close();

            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }



    // ✅ **PASTE THIS METHOD EXACTLY HERE**
    public List<Food> getFoodByDonor(int donorId) {
        List<Food> list = new ArrayList<>();

        String sql = "SELECT * FROM food_posts WHERE donor_id = ? ORDER BY posted_at DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food f = new Food();

                f.setFoodId(rs.getInt("food_id"));
                f.setDonorId(rs.getInt("donor_id"));
                f.setTitle(rs.getString("title"));
                f.setDescription(rs.getString("description"));
                f.setQuantity(rs.getString("quantity"));
                f.setFoodType(rs.getString("food_type"));
                f.setExpiryTime(rs.getString("expiry_time"));
                f.setPickupAddress(rs.getString("pickup_address"));
                f.setStatus(rs.getString("status"));

                list.add(f);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public List<Food> getAvailableFood() {
        List<Food> list = new ArrayList<>();

        String sql = "SELECT * FROM food_posts WHERE status='available' ORDER BY posted_at DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food f = new Food();
                f.setFoodId(rs.getInt("food_id"));
                f.setDonorId(rs.getInt("donor_id"));
                f.setTitle(rs.getString("title"));
                f.setDescription(rs.getString("description"));
                f.setQuantity(rs.getString("quantity"));
                f.setFoodType(rs.getString("food_type"));
                f.setExpiryTime(rs.getString("expiry_time"));
                f.setPickupAddress(rs.getString("pickup_address"));
                f.setStatus(rs.getString("status"));

                list.add(f);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public List<Food> getAllAvailableFood() {
        List<Food> list = new ArrayList<>();

        String sql = "SELECT * FROM food_posts WHERE status='available' ORDER BY posted_at DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food f = new Food();

                f.setFoodId(rs.getInt("food_id"));
                f.setDonorId(rs.getInt("donor_id"));
                f.setTitle(rs.getString("title"));
                f.setDescription(rs.getString("description"));
                f.setQuantity(rs.getString("quantity"));
                f.setFoodType(rs.getString("food_type"));
                f.setExpiryTime(rs.getString("expiry_time"));
                f.setPickupAddress(rs.getString("pickup_address"));
                f.setStatus(rs.getString("status"));

                list.add(f);
            }
            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    
    
   
    public List<Food> getPostsByDonorId(int donorId) {
        List<Food> list = new ArrayList<>();

        String sql = "SELECT * FROM food_posts WHERE donor_id=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food f = new Food();
                f.setFoodId(rs.getInt("food_id"));
                f.setTitle(rs.getString("title"));
                f.setDescription(rs.getString("description"));
                f.setQuantity(rs.getString("quantity"));
                f.setFoodType(rs.getString("food_type"));
                f.setExpiryTime(rs.getString("expiry_time"));
                f.setPickupAddress(rs.getString("pickup_address"));
             //   f.setPhotoUrl(rs.getString("photo_url"));
                f.setStatus(rs.getString("status"));

                list.add(f);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
		return list;
    }
    public List<Food> getFoodByDonorId(int donorId) {

        List<Food> list = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);

            String sql = "SELECT * FROM food_posts WHERE donor_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, donorId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food f = new Food();

                f.setFoodId(rs.getInt("food_id"));
                f.setDonorId(rs.getInt("donor_id"));
                f.setTitle(rs.getString("title"));
                f.setDescription(rs.getString("description"));
                f.setQuantity(rs.getString("quantity"));
                f.setFoodType(rs.getString("food_type"));     // ✔ FIXED
                f.setExpiryTime(rs.getString("expiry_time")); // ✔ FIXED
                f.setPickupAddress(rs.getString("pickup_address"));
                f.setStatus(rs.getString("status"));

                list.add(f);
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
  
    public List<Food> getAllFoodPosts() {

        List<Food> list = new ArrayList<>();

        String sql = "SELECT fp.*, u.name AS donor_name " +
                     "FROM food_posts fp " +
                     "JOIN users u ON fp.donor_id = u.user_id " +
                     "ORDER BY fp.food_id DESC";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Food f = new Food();

                f.setFoodId(rs.getInt("food_id"));
                f.setDonorId(rs.getInt("donor_id"));
                f.setDonorName(rs.getString("donor_name")); // ADD field in DTO
                f.setTitle(rs.getString("title"));
                f.setDescription(rs.getString("description"));
                f.setQuantity(rs.getString("quantity"));
                f.setFoodType(rs.getString("food_type"));
                f.setExpiryTime(rs.getString("expiry_time"));
                f.setPickupAddress(rs.getString("pickup_address"));
                f.setStatus(rs.getString("status"));

                list.add(f);
            }
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
    public boolean updateFoodStatus(int foodId, String status) {
        String sql = "UPDATE food_posts SET status=? WHERE food_id=?";

        try (Connection con = Dbconnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, foodId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

}
