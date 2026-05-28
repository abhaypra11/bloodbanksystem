package com.bloodbank.dao;

import com.bloodbank.model.BloodStock;
import com.bloodbank.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BloodStockDAO {

    public List<BloodStock> getAllStock() {
        List<BloodStock> list = new ArrayList<>();
        String sql = "SELECT * FROM blood_stock ORDER BY blood_group";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapStock(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public BloodStock getStockByBloodGroup(String bloodGroup) {
        String sql = "SELECT * FROM blood_stock WHERE blood_group = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, bloodGroup);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapStock(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateStock(String bloodGroup, int units) {
        String sql = "UPDATE blood_stock SET units_available = units_available + ?, last_updated = CURRENT_TIMESTAMP WHERE blood_group = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, units);
            ps.setString(2, bloodGroup);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean reduceStock(String bloodGroup, int units) {
        String sql = "UPDATE blood_stock SET units_available = units_available - ?, last_updated = CURRENT_TIMESTAMP WHERE blood_group = ? AND units_available >= ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, units);
            ps.setString(2, bloodGroup);
            ps.setInt(3, units);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private BloodStock mapStock(ResultSet rs) throws SQLException {
        BloodStock stock = new BloodStock();
        stock.setId(rs.getInt("id"));
        stock.setBloodGroup(rs.getString("blood_group"));
        stock.setUnitsAvailable(rs.getInt("units_available"));
        stock.setLastUpdated(rs.getTimestamp("last_updated"));
        return stock;
    }
}