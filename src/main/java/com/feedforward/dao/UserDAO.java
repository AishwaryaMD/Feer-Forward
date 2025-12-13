package com.feedforward.dao;

import com.feedforward.dto.User;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    private final String url = "jdbc:mysql://localhost:3306/feed-forward";
    private final String user = "root";
    private final String pass = "tiger";

    // REGISTER USER
    public boolean registerUser(User u) {

        String sql = "INSERT INTO users (name, email, phone, password, role, address) VALUES (?, ?, ?, ?, ?, ?)";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, u.getName());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPhone());
            ps.setString(4, u.getPassword());
            ps.setString(5, u.getRole());
            ps.setString(6, u.getAddress());

            int row = ps.executeUpdate();

            ps.close();
            con.close();

            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }


    // LOGIN USER
    public User loginUser(String email, String password) {


    	    String sql = "SELECT * FROM users WHERE email=? AND password=?";

    	    try {
    	        Class.forName("com.mysql.cj.jdbc.Driver");

    	        Connection con = DriverManager.getConnection(url, user, pass);
    	        PreparedStatement ps = con.prepareStatement(sql);

    	        ps.setString(1, email);
    	        ps.setString(2, password);

    	        ResultSet rs = ps.executeQuery();

    	        
    	        if (rs.next()) {
    	            User u = new User();
    	            u.setId(rs.getInt("user_id"));        // ✔ IMPORTANT
    	            u.setName(rs.getString("name"));
    	            u.setEmail(rs.getString("email"));
    	            u.setPhone(rs.getString("phone"));
    	            u.setPassword(rs.getString("password"));
    	            u.setRole(rs.getString("role"));
    	            u.setAddress(rs.getString("address"));
    	            return u;
    	        }

    	        con.close();

    	    } catch (Exception e) {
    	        e.printStackTrace();
    	    }

    	    return null;
    	}
    public boolean updateUser(int id, String name, String phone, String address, String password) {

        String sql = "UPDATE users SET name=?, phone=?, address=?, password=? WHERE user_id=?";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(url, user, pass);
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, name);
            ps.setString(2, phone);
            ps.setString(3, address);
            ps.setString(4, password);
            ps.setInt(5, id);

            int row = ps.executeUpdate();
            con.close();

            return row > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
  // <-- closes updateUser() method

public List<User> getAllReceivers() {
    List<User> list = new ArrayList<>();
    ReceiverStatusDAO statusDao = new ReceiverStatusDAO();
    
    String sql = "SELECT * FROM users WHERE role='receiver'";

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
            
            u.setReceiverStatus(statusDao.getStatus(u.getId()));

            list.add(u);
        }

        con.close();

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}
public boolean deleteUser(int id) {

    String sql = "DELETE FROM users WHERE user_id=?";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pass);
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setInt(1, id);

        int row = ps.executeUpdate();
        con.close();

        return row > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}
public User getUserById(int id) {
    String sql = "SELECT * FROM users WHERE user_id=?";
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(url, user, pass);
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            User u = new User();
            u.setId(rs.getInt("user_id"));
            u.setName(rs.getString("name"));
            u.setEmail(rs.getString("email"));
            u.setPhone(rs.getString("phone"));
            u.setAddress(rs.getString("address"));
            u.setRole(rs.getString("role"));
            // set receiver status if needed
            ReceiverStatusDAO statusDao = new ReceiverStatusDAO();
            u.setReceiverStatus(statusDao.getStatus(u.getId()));
            con.close();
            return u;
        }
        con.close();
    } catch (Exception e) { e.printStackTrace(); }
    return null;
}

}

