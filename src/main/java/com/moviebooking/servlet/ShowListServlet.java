package com.moviebooking.servlet;

import com.moviebooking.dao.MovieDAO;
import com.moviebooking.dao.ShowDAO;
import com.moviebooking.dao.TheaterDAO;
import com.moviebooking.model.Movie;
import com.moviebooking.model.Show;
import com.moviebooking.model.Theater;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/shows")
public class ShowListServlet extends HttpServlet {

    private final ShowDAO showDAO = new ShowDAO();
    private final MovieDAO movieDAO = new MovieDAO();
    private final TheaterDAO theaterDAO = new TheaterDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        List<Show> shows = showDAO.getAllShows();
        List<Movie> movies = movieDAO.getAllMovies();
        List<Theater> theaters = theaterDAO.getAllTheaters();

        request.setAttribute("shows", shows);
        request.setAttribute("movies", movies);
        request.setAttribute("theaters", theaters);

        request.getRequestDispatcher("/jsp/manageShows.jsp").forward(request, response);
    }
}

