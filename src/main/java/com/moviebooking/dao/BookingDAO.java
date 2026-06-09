package com.moviebooking.dao;

import com.moviebooking.model.Booking;
import com.moviebooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    public int createBooking(Booking booking) {
        Connection conn = null;
        PreparedStatement psBooking = null;
        PreparedStatement psSeat = null;
        ResultSet rs = null;

        String insertBookingSql = "INSERT INTO bookings (user_id, show_id, total_amount, status) VALUES (?, ?, ?, ?)";
        String insertSeatSql = "INSERT INTO booked_seats (booking_id, seat_number) VALUES (?, ?)";

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false);

            psBooking = conn.prepareStatement(insertBookingSql, Statement.RETURN_GENERATED_KEYS);
            psBooking.setInt(1, booking.getUserId());
            psBooking.setInt(2, booking.getShowId());
            psBooking.setDouble(3, booking.getTotalAmount());
            psBooking.setString(4, booking.getStatus() != null ? booking.getStatus() : "BOOKED");
            psBooking.executeUpdate();

            rs = psBooking.getGeneratedKeys();
            int bookingId = -1;
            if (rs.next()) {
                bookingId = rs.getInt(1);
            } else {
                throw new SQLException("Creating booking failed, no ID obtained.");
            }
            booking.setBookingId(bookingId);

            psSeat = conn.prepareStatement(insertSeatSql);
            for (String seat : booking.getSeats()) {
                psSeat.setInt(1, bookingId);
                psSeat.setString(2, seat);
                psSeat.addBatch();
            }
            psSeat.executeBatch();

            conn.commit();
            return bookingId;
        } catch (SQLException e) {
            e.printStackTrace();
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return -1;
        } finally {
            try {
                if (rs != null) rs.close();
                if (psBooking != null) psBooking.close();
                if (psSeat != null) psSeat.close();
                if (conn != null) conn.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }

    public boolean cancelBooking(int bookingId) {
        String sql = "UPDATE bookings SET status = 'CANCELLED' WHERE booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Booking> getBookingsByUser(int userId) {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location, s.show_date, s.show_time " +
                     "FROM bookings b " +
                     "JOIN shows s ON b.show_id = s.show_id " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "WHERE b.user_id = ? " +
                     "ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Booking booking = mapRowToBooking(rs);
                    booking.setSeats(getSeatsForBooking(booking.getBookingId(), conn));
                    list.add(booking);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Booking getBookingById(int bookingId) {
        String sql = "SELECT b.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location, s.show_date, s.show_time, u.name AS user_name, u.email AS user_email " +
                     "FROM bookings b " +
                     "JOIN users u ON b.user_id = u.user_id " +
                     "JOIN shows s ON b.show_id = s.show_id " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "WHERE b.booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Booking booking = mapRowToBooking(rs);
                    booking.setUserName(rs.getString("user_name"));
                    booking.setUserEmail(rs.getString("user_email"));
                    booking.setSeats(getSeatsForBooking(bookingId, conn));
                    return booking;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Booking> getAllBookings() {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location, s.show_date, s.show_time, u.name AS user_name, u.email AS user_email " +
                     "FROM bookings b " +
                     "JOIN users u ON b.user_id = u.user_id " +
                     "JOIN shows s ON b.show_id = s.show_id " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Booking booking = mapRowToBooking(rs);
                booking.setUserName(rs.getString("user_name"));
                booking.setUserEmail(rs.getString("user_email"));
                booking.setSeats(getSeatsForBooking(booking.getBookingId(), conn));
                list.add(booking);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<String> getBookedSeats(int showId) {
        List<String> list = new ArrayList<>();
        String sql = "SELECT bs.seat_number " +
                     "FROM booked_seats bs " +
                     "JOIN bookings b ON bs.booking_id = b.booking_id " +
                     "WHERE b.show_id = ? AND b.status = 'BOOKED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, showId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(rs.getString("seat_number"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Booking> getRecentBookings(int limit) {
        List<Booking> list = new ArrayList<>();
        String sql = "SELECT b.*, m.title AS movie_title, m.poster_url AS movie_poster, t.name AS theater_name, t.location AS theater_location, s.show_date, s.show_time, u.name AS user_name, u.email AS user_email " +
                     "FROM bookings b " +
                     "JOIN users u ON b.user_id = u.user_id " +
                     "JOIN shows s ON b.show_id = s.show_id " +
                     "JOIN movies m ON s.movie_id = m.movie_id " +
                     "JOIN theaters t ON s.theater_id = t.theater_id " +
                     "ORDER BY b.booking_date DESC LIMIT ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Booking booking = mapRowToBooking(rs);
                    booking.setUserName(rs.getString("user_name"));
                    booking.setUserEmail(rs.getString("user_email"));
                    booking.setSeats(getSeatsForBooking(booking.getBookingId(), conn));
                    list.add(booking);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public double getTotalRevenue() {
        String sql = "SELECT SUM(total_amount) FROM bookings WHERE status = 'BOOKED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getDouble(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }

    public int getBookingCount() {
        String sql = "SELECT COUNT(*) FROM bookings WHERE status = 'BOOKED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private List<String> getSeatsForBooking(int bookingId, Connection conn) throws SQLException {
        List<String> seats = new ArrayList<>();
        String sql = "SELECT seat_number FROM booked_seats WHERE booking_id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, bookingId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    seats.add(rs.getString("seat_number"));
                }
            }
        }
        return seats;
    }

    private Booking mapRowToBooking(ResultSet rs) throws SQLException {
        Booking booking = new Booking();
        booking.setBookingId(rs.getInt("booking_id"));
        booking.setUserId(rs.getInt("user_id"));
        booking.setShowId(rs.getInt("show_id"));
        booking.setBookingDate(rs.getTimestamp("booking_date"));
        booking.setTotalAmount(rs.getDouble("total_amount"));
        booking.setStatus(rs.getString("status"));

        try {
            booking.setMovieTitle(rs.getString("movie_title"));
            booking.setMoviePosterUrl(rs.getString("movie_poster"));
            booking.setTheaterName(rs.getString("theater_name"));
            booking.setTheaterLocation(rs.getString("theater_location"));

            Date showDate = rs.getDate("show_date");
            Time showTime = rs.getTime("show_time");

            if (showDate != null) {
                booking.setShowDate(showDate.toString());
            }
            if (showTime != null) {
                java.time.LocalTime lt = showTime.toLocalTime();
                booking.setShowTime(lt.format(java.time.format.DateTimeFormatter.ofPattern("hh:mm a")));
            }
        } catch (SQLException e) {
        }

        return booking;
    }
}

