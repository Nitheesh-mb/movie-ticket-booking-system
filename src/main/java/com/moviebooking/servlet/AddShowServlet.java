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

@WebServlet("/admin/add-show")
public class AddShowServlet extends HttpServlet {

    private final ShowDAO showDAO = new ShowDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String movieIdParam = request.getParameter("movieId");
        String theaterIdParam = request.getParameter("theaterId");
        String dateParam = request.getParameter("showDate");
        String timeParam = request.getParameter("showTime");
        String priceParam = request.getParameter("ticketPrice");

        if (movieIdParam == null || theaterIdParam == null || dateParam == null || timeParam == null || priceParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/shows?error=Invalid inputs. Show not added.");
            return;
        }

        try {
            int movieId = Integer.parseInt(movieIdParam);
            int theaterId = Integer.parseInt(theaterIdParam);
            double ticketPrice = Double.parseDouble(priceParam);

            Date showDate = Date.valueOf(dateParam);
            Time showTime = Time.valueOf(timeParam + ":00");

            Show show = new Show();
            show.setMovieId(movieId);
            show.setTheaterId(theaterId);
            show.setShowDate(showDate);
            show.setShowTime(showTime);
            show.setTicketPrice(ticketPrice);

            if (showDAO.addShow(show)) {
                response.sendRedirect(request.getContextPath() + "/admin/shows?success=Show added successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/shows?error=Failed to add show.");
            }
        } catch (IllegalArgumentException e) {
            response.sendRedirect(request.getContextPath() + "/admin/shows?error=Invalid date or time format.");
        }
    }
}

