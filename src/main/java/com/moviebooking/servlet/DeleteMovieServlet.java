package com.moviebooking.servlet;

import com.moviebooking.dao.MovieDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/delete-movie")
public class DeleteMovieServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("movieId");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/movies?error=No movie selected.");
            return;
        }

        try {
            int movieId = Integer.parseInt(idParam);
            if (movieDAO.deleteMovie(movieId)) {
                response.sendRedirect(request.getContextPath() + "/admin/movies?success=Movie deleted successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/movies?error=Failed to delete movie.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/movies?error=Invalid movie ID.");
        }
    }
}

