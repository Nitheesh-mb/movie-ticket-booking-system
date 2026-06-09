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
import java.util.Arrays;
import java.util.List;

@WebServlet("/book-ticket")
public class BookTicketServlet extends HttpServlet {

    private final ShowDAO showDAO = new ShowDAO();
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?error=Please login to book tickets.");
            return;
        }

        String showIdParam = request.getParameter("showId");
        String seatsParam = request.getParameter("seats");

        if (showIdParam == null || seatsParam == null || seatsParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/movies?error=Invalid booking details.");
            return;
        }

        try {
            int showId = Integer.parseInt(showIdParam);
            Show show = showDAO.getShowById(showId);

            if (show == null) {
                response.sendRedirect(request.getContextPath() + "/movies?error=Show not found.");
                return;
            }

            List<String> seatsToBook = Arrays.asList(seatsParam.split(","));
            
            List<String> alreadyBooked = bookingDAO.getBookedSeats(showId);
            for (String seat : seatsToBook) {
                if (alreadyBooked.contains(seat)) {
                    response.sendRedirect(request.getContextPath() + "/select-seats?showId=" + showId + "&error=Some seats were already booked. Please try again.");
                    return;
                }
            }

            double totalAmount = seatsToBook.size() * show.getTicketPrice();

            Booking booking = new Booking();
            booking.setUserId(user.getUserId());
            booking.setShowId(showId);
            booking.setTotalAmount(totalAmount);
            booking.setSeats(seatsToBook);
            booking.setStatus("BOOKED");

            int bookingId = bookingDAO.createBooking(booking);

            if (bookingId > 0) {
                response.sendRedirect(request.getContextPath() + "/booking-confirmation?id=" + bookingId);
            } else {
                response.sendRedirect(request.getContextPath() + "/select-seats?showId=" + showId + "&error=Booking failed. Please try again.");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/movies?error=Invalid parameters.");
        }
    }
}

