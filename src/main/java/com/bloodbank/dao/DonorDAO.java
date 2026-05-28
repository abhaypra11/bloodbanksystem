package com.bloodbank.dao;


import com.bloodbank.model.Donor;
import com.bloodbank.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DonorDAO {

    public boolean addDonor(Donor donor) {
        String sql = "INSERT INTO donors (name, email, password, blood_group, age, phone, address, gender) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, donor.getName());
            ps.setString(2, donor.getEmail());
            ps.setString(3, donor.getPassword());
            ps.setString(4, donor.getBloodGroup());
            ps.setInt(5, donor.getAge());
            ps.setString(6, donor.getPhone());
            ps.setString(7, donor.getAddress());
            ps.setString(8, donor.getGender());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Donor getDonorByEmail(String email) {
        String sql = "SELECT * FROM donors WHERE email = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapDonor(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Donor getDonorById(int id) {
        String sql = "SELECT * FROM donors WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapDonor(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Donor> getAllDonors() {
        List<Donor> donors = new ArrayList<>();
        String sql = "SELECT * FROM donors ORDER BY created_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                donors.add(mapDonor(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return donors;
    }

    public boolean validateDonor(String email, String password) {
        String sql = "SELECT * FROM donors WHERE email = ? AND password = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            return rs.next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private Donor mapDonor(ResultSet rs) throws SQLException {
        Donor donor = new Donor();
        donor.setId(rs.getInt("id"));
        donor.setName(rs.getString("name"));
        donor.setEmail(rs.getString("email"));
        donor.setPassword(rs.getString("password"));
        donor.setBloodGroup(rs.getString("blood_group"));
        donor.setAge(rs.getInt("age"));
        donor.setPhone(rs.getString("phone"));
        donor.setAddress(rs.getString("address"));
        donor.setGender(rs.getString("gender"));
        donor.setLastDonation(rs.getDate("last_donation"));
        donor.setCreatedAt(rs.getTimestamp("created_at"));
        return donor;
    }
}
