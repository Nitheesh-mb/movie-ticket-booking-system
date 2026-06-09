package com.moviebooking.servlet;

import com.moviebooking.dao.BookingDAO;
import com.moviebooking.dao.MovieDAO;
import com.moviebooking.dao.UserDAO;
import com.moviebooking.model.Booking;
import com.moviebooking.model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();
    private final UserDAO userDAO = new UserDAO();
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        int totalMovies = movieDAO.getMovieCount();
        int totalUsers = userDAO.getUserCount();
        int totalBookings = bookingDAO.getBookingCount();
        double totalRevenue = bookingDAO.getTotalRevenue();

        List<Booking> recentBookings = bookingDAO.getRecentBookings(10);
        List<Movie> popularMovies = movieDAO.getMostPopularMovies(5);

        request.setAttribute("totalMovies", totalMovies);
        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalBookings", totalBookings);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentBookings", recentBookings);
        request.setAttribute("popularMovies", popularMovies);

        request.getRequestDispatcher("/jsp/adminDashboard.jsp").forward(request, response);
    }
}

