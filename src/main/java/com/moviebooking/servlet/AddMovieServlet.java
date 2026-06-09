package com.moviebooking.servlet;

import com.moviebooking.dao.MovieDAO;
import com.moviebooking.model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/add-movie")
public class AddMovieServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String title = request.getParameter("title");
        String genre = request.getParameter("genre");
        String language = request.getParameter("language");
        String durationParam = request.getParameter("duration");
        String description = request.getParameter("description");
        String posterUrl = request.getParameter("posterUrl");

        if (title == null || title.trim().isEmpty() || durationParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/movies?error=Invalid inputs. Movie not added.");
            return;
        }

        try {
            int duration = Integer.parseInt(durationParam);
            Movie movie = new Movie();
            movie.setTitle(title.trim());
            movie.setGenre(genre);
            movie.setLanguage(language);
            movie.setDuration(duration);
            movie.setDescription(description);
            movie.setPosterUrl(posterUrl);

            if (movieDAO.addMovie(movie)) {
                response.sendRedirect(request.getContextPath() + "/admin/movies?success=Movie added successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/movies?error=Failed to add movie.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/movies?error=Invalid duration value.");
        }
    }
}

