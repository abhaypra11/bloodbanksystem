package com.bloodbank.dao;



import com.bloodbank.model.BloodRequest;
import com.bloodbank.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BloodRequestDAO {

    public boolean addRequest(BloodRequest request) {
        String sql = "INSERT INTO blood_requests (patient_name, blood_group, units_required, hospital, contact, reason) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, request.getPatientName());
            ps.setString(2, request.getBloodGroup());
            ps.setInt(3, request.getUnitsRequired());
            ps.setString(4, request.getHospital());
            ps.setString(5, request.getContact());
            ps.setString(6, request.getReason());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<BloodRequest> getAllRequests() {
        List<BloodRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM blood_requests ORDER BY requested_at DESC";
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) list.add(mapRequest(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<BloodRequest> getRequestsByStatus(String status) {
        List<BloodRequest> list = new ArrayList<>();
        String sql = "SELECT * FROM blood_requests WHERE status = ? ORDER BY requested_at DESC";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) list.add(mapRequest(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean updateStatus(int id, String status) {
        String sql = "UPDATE blood_requests SET status = ? WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setInt(2, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public BloodRequest getRequestById(int id) {
        String sql = "SELECT * FROM blood_requests WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapRequest(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private BloodRequest mapRequest(ResultSet rs) throws SQLException {
        BloodRequest r = new BloodRequest();
        r.setId(rs.getInt("id"));
        r.setPatientName(rs.getString("patient_name"));
        r.setBloodGroup(rs.getString("blood_group"));
        r.setUnitsRequired(rs.getInt("units_required"));
        r.setHospital(rs.getString("hospital"));
        r.setContact(rs.getString("contact"));
        r.setReason(rs.getString("reason"));
        r.setStatus(rs.getString("status"));
        r.setRequestedAt(rs.getTimestamp("requested_at"));
        return r;
    }
}