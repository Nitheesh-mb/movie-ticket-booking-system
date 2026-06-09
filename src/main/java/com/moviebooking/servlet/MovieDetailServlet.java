package com.moviebooking.servlet;

import com.moviebooking.dao.MovieDAO;
import com.moviebooking.dao.ShowDAO;
import com.moviebooking.model.Movie;
import com.moviebooking.model.Show;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/movie-detail")
public class MovieDetailServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();
    private final ShowDAO showDAO = new ShowDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/movies");
            return;
        }

        try {
            int movieId = Integer.parseInt(idParam);
            Movie movie = movieDAO.getMovieById(movieId);
            
            if (movie == null) {
                response.sendRedirect(request.getContextPath() + "/movies?error=Movie not found.");
                return;
            }

            List<Show> shows = showDAO.getShowsByMovie(movieId);
            int userRating = 0;

            request.setAttribute("movie", movie);
            request.setAttribute("shows", shows);
            request.setAttribute("userRating", userRating);

            request.getRequestDispatcher("/jsp/movieDetails.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/movies");
        }
    }
}
