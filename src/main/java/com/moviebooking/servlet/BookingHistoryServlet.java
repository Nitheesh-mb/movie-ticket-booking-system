package com.moviebooking.servlet;

import com.moviebooking.dao.BookingDAO;
import com.moviebooking.model.Booking;
import com.moviebooking.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/booking-history")
public class BookingHistoryServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login?error=Please login to view history.");
            return;
        }

        List<Booking> bookings = bookingDAO.getBookingsByUser(user.getUserId());
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("/jsp/bookingHistory.jsp").forward(request, response);
    }
}

