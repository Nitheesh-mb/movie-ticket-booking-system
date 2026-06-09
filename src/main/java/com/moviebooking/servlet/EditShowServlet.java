package com.moviebooking.servlet;

import com.moviebooking.dao.ShowDAO;
import com.moviebooking.model.Show;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/admin/edit-show")
public class EditShowServlet extends HttpServlet {

    private final ShowDAO showDAO = new ShowDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String showIdParam = request.getParameter("showId");
        String movieIdParam = request.getParameter("movieId");
        String theaterIdParam = request.getParameter("theaterId");
        String dateParam = request.getParameter("showDate");
        String timeParam = request.getParameter("showTime");
        String priceParam = request.getParameter("ticketPrice");

        if (showIdParam == null || movieIdParam == null || theaterIdParam == null || dateParam == null || timeParam == null || priceParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/shows?error=Invalid inputs.");
            return;
        }

        try {
            int showId = Integer.parseInt(showIdParam);
            int movieId = Integer.parseInt(movieIdParam);
            int theaterId = Integer.parseInt(theaterIdParam);
            double ticketPrice = Double.parseDouble(priceParam);

            Show show = showDAO.getShowById(showId);
            if (show == null) {
                response.sendRedirect(request.getContextPath() + "/admin/shows?error=Show not found.");
                return;
            }

            Date showDate = Date.valueOf(dateParam);

            String timeStr = timeParam;
            if (timeStr.length() == 5) {
                timeStr += ":00";
            }
            Time showTime = Time.valueOf(timeStr);

            show.setMovieId(movieId);
            show.setTheaterId(theaterId);
            show.setShowDate(showDate);
            show.setShowTime(showTime);
            show.setTicketPrice(ticketPrice);

            if (showDAO.updateShow(show)) {
                response.sendRedirect(request.getContextPath() + "/admin/shows?success=Show updated successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/shows?error=Failed to update show.");
            }
        } catch (IllegalArgumentException e) {
            response.sendRedirect(request.getContextPath() + "/admin/shows?error=Invalid parameters.");
        }
    }
}

