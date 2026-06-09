package com.moviebooking.servlet;

import com.moviebooking.dao.BookingDAO;
import com.moviebooking.dao.ShowDAO;
import com.moviebooking.model.Booking;
import com.moviebooking.model.Show;
import com.moviebooking.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

@WebServlet("/cancel-booking")
public class CancelBookingServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();
    private final ShowDAO showDAO = new ShowDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?error=Please login to cancel bookings.");
            return;
        }

        String bookingIdParam = request.getParameter("bookingId");
        if (bookingIdParam == null || bookingIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/booking-history?error=Invalid booking ID.");
            return;
        }

        try {
            int bookingId = Integer.parseInt(bookingIdParam);
            Booking booking = bookingDAO.getBookingById(bookingId);
            if (booking == null) {
                response.sendRedirect(request.getContextPath() + "/booking-history?error=Booking not found.");
                return;
            }

            if (booking.getUserId() != user.getUserId()) {
                response.sendRedirect(request.getContextPath() + "/booking-history?error=Access denied.");
                return;
            }

            if ("CANCELLED".equals(booking.getStatus())) {
                response.sendRedirect(request.getContextPath() + "/booking-history?error=Booking is already cancelled.");
                return;
            }

            Show show = showDAO.getShowById(booking.getShowId());
            if (show == null) {
                response.sendRedirect(request.getContextPath() + "/booking-history?error=Show details not found.");
                return;
            }

            LocalDate showDate = show.getShowDate().toLocalDate();
            LocalTime showTime = show.getShowTime().toLocalTime();
            LocalDateTime showDateTime = LocalDateTime.of(showDate, showTime);

            if (showDateTime.isBefore(LocalDateTime.now())) {
                response.sendRedirect(request.getContextPath() + "/booking-history?error=Cannot cancel booking after show has started.");
                return;
            }

            if (bookingDAO.cancelBooking(bookingId)) {
                response.sendRedirect(request.getContextPath() + "/booking-history?success=Booking " + bookingId + " has been cancelled successfully.");
            } else {
                response.sendRedirect(request.getContextPath() + "/booking-history?error=Failed to cancel booking. Please try again later.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/booking-history?error=Invalid parameters.");
        }
    }
}

