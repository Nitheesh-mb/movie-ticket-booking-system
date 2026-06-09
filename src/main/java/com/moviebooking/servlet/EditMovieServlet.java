package com.moviebooking.servlet;

import com.moviebooking.dao.MovieDAO;
import com.moviebooking.model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/edit-movie")
public class EditMovieServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("movieId");
        String title = request.getParameter("title");
        String genre = request.getParameter("genre");
        String language = request.getParameter("language");
        String durationParam = request.getParameter("duration");
        String description = request.getParameter("description");
        String posterUrl = request.getParameter("posterUrl");

        if (idParam == null || title == null || title.trim().isEmpty() || durationParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/movies?error=Invalid inputs.");
            return;
        }

        try {
            int movieId = Integer.parseInt(idParam);
            int duration = Integer.parseInt(durationParam);

            Movie movie = movieDAO.getMovieById(movieId);
            if (movie == null) {
                response.sendRedirect(request.getContextPath() + "/admin/movies?error=Movie not found.");
                return;
            }

            movie.setTitle(title.trim());
            movie.setGenre(genre);
            movie.setLanguage(language);
            movie.setDuration(duration);
            movie.setDescription(description);
            movie.setPosterUrl(posterUrl);

            if (movieDAO.updateMovie(movie)) {
                response.sendRedirect(request.getContextPath() + "/admin/movies?success=Movie updated successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/movies?error=Failed to update movie.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/movies?error=Invalid parameters.");
        }
    }
}

