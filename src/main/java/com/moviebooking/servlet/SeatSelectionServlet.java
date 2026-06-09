package com.moviebooking.servlet;

import com.moviebooking.dao.BookingDAO;
import com.moviebooking.dao.ShowDAO;
import com.moviebooking.dao.TheaterDAO;
import com.moviebooking.model.Show;
import com.moviebooking.model.Theater;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/select-seats")
public class SeatSelectionServlet extends HttpServlet {

    private final ShowDAO showDAO = new ShowDAO();
    private final TheaterDAO theaterDAO = new TheaterDAO();
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String showIdParam = request.getParameter("showId");
        if (showIdParam == null || showIdParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        try {
            int showId = Integer.parseInt(showIdParam);
            Show show = showDAO.getShowById(showId);
            if (show == null) {
                response.sendRedirect(request.getContextPath() + "/movies?error=Show not found.");
                return;
            }

            Theater theater = theaterDAO.getTheaterById(show.getTheaterId());
            if (theater == null) {
                response.sendRedirect(request.getContextPath() + "/movies?error=Theater not found.");
                return;
            }

            List<String> bookedSeats = bookingDAO.getBookedSeats(showId);

            request.setAttribute("show", show);
            request.setAttribute("theater", theater);
            request.setAttribute("bookedSeats", bookedSeats);
            request.setAttribute("seatRows", theater.getSeatRows());
            request.setAttribute("seatCols", theater.getSeatCols());

            request.getRequestDispatcher("/jsp/seatSelection.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/movies");
        }
    }
}

