package com.moviebooking.dao;

import com.moviebooking.model.Show;
import com.moviebooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ShowDAO {

    public boolean addShow(Show show) {
        String sql = "INSERT INTO shows (movie_id, theater_id, show_date, show_time, ticket_price) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, show.getMovieId());
            ps.setInt(2, show.getTheaterId());
            ps.setDate(3, show.getShowDate());
            ps.setTime(4, show.getShowTime());
            ps.setDouble(5, show.getTicketPrice());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean updateShow(Show show) {
        String sql = "UPDATE shows SET movie_id = ?, theater_id = ?, show_date = ?, show_time = ?, ticket_price = ? WHERE show_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, show.getMovieId());
            ps.setInt(2, show.getTheaterId());
            ps.setDate(3, show.getShowDate());
            ps.setTime(4, show.getShowTime());
            ps.setDouble(5, show.getTicketPrice());
            ps.setInt(6, show.getShowId());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteShow(int showId) {
        String sql = "DELETE FROM shows WHERE show_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Show getShowById(int showId) {
        String sql = "SELECT s.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location " +
                     "FROM shows s " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "WHERE s.show_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRowToShow(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Show> getShowsByMovie(int movieId) {
        List<Show> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location " +
                     "FROM shows s " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "WHERE s.movie_id = ? AND s.show_date >= CURDATE() " +
                     "ORDER BY s.show_date ASC, s.show_time ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToShow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Show> getShowsByTheater(int theaterId) {
        List<Show> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location " +
                     "FROM shows s " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "WHERE s.theater_id = ? " +
                     "ORDER BY s.show_date DESC, s.show_time DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, theaterId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRowToShow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Show> getAllShows() {
        List<Show> list = new ArrayList<>();
        String sql = "SELECT s.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location " +
                     "FROM shows s " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "ORDER BY s.show_date DESC, s.show_time DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRowToShow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Show mapRowToShow(ResultSet rs) throws SQLException {
        Show show = new Show();
        show.setShowId(rs.getInt("show_id"));
        show.setMovieId(rs.getInt("movie_id"));
        show.setTheaterId(rs.getInt("theater_id"));
        show.setShowDate(rs.getDate("show_date"));
        show.setShowTime(rs.getTime("show_time"));
        show.setTicketPrice(rs.getDouble("ticket_price"));

        try {
            show.setMovieTitle(rs.getString("movie_title"));
            show.setMoviePosterUrl(rs.getString("movie_poster"));
            show.setTheaterName(rs.getString("theater_name"));
            show.setTheaterLocation(rs.getString("theater_location"));
        } catch (SQLException e) {
        }

        return show;
    }
}

