package com.moviebooking.dao;

import com.moviebooking.model.Theater;
import com.moviebooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TheaterDAO {

    public boolean addTheater(Theater theater) {
        String sql = "INSERT INTO theaters (name, location, total_seats, seat_rows, seat_cols) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, theater.getName());
            ps.setString(2, theater.getLocation());
            ps.setInt(3, theater.getTotalSeats());
            ps.setInt(4, theater.getSeatRows());
            ps.setInt(5, theater.getSeatCols());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateTheater(Theater theater) {
        String sql = "UPDATE theaters SET name = ?, location = ?, total_seats = ?, seat_rows = ?, seat_cols = ? WHERE theater_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, theater.getName());
            ps.setString(2, theater.getLocation());
            ps.setInt(3, theater.getTotalSeats());
            ps.setInt(4, theater.getSeatRows());
            ps.setInt(5, theater.getSeatCols());
            ps.setInt(6, theater.getTheaterId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteTheater(int theaterId) {
        String sql = "DELETE FROM theaters WHERE theater_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, theaterId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Theater getTheaterById(int theaterId) {
        String sql = "SELECT * FROM theaters WHERE theater_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, theaterId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToTheater(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Theater> getAllTheaters() {
        List<Theater> list = new ArrayList<>();
        String sql = "SELECT * FROM theaters ORDER BY name ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRowToTheater(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Theater mapRowToTheater(ResultSet rs) throws SQLException {
        Theater theater = new Theater();
        theater.setTheaterId(rs.getInt("theater_id"));
        theater.setName(rs.getString("name"));
        theater.setLocation(rs.getString("location"));
        theater.setTotalSeats(rs.getInt("total_seats"));
        theater.setSeatRows(rs.getInt("seat_rows"));
        theater.setSeatCols(rs.getInt("seat_cols"));
        return theater;
    }
}

