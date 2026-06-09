package com.moviebooking.servlet;

import com.moviebooking.dao.MovieDAO;
import com.moviebooking.model.Movie;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

@WebServlet("/movies")
public class MovieListServlet extends HttpServlet {

    private final MovieDAO movieDAO = new MovieDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String genre = request.getParameter("genre");
        String language = request.getParameter("language");
        String keyword = request.getParameter("keyword");

        List<Movie> movies = movieDAO.searchMovies(genre, language, keyword);

        if (movies.isEmpty() && keyword != null && !keyword.trim().isEmpty()) {
            com.google.gson.JsonObject movieJson = com.moviebooking.util.OMDbService.fetchMovieByTitle(keyword.trim());
            if (movieJson != null && "True".equalsIgnoreCase(movieJson.get("Response").getAsString())) {
                String title = movieJson.get("Title").getAsString();
                List<Movie> existing = movieDAO.searchMovies(null, null, title);
                if (existing.isEmpty()) {
                    Movie movie = new Movie();
                    movie.setTitle(title);
                    
                    String fullGenre = movieJson.has("Genre") ? movieJson.get("Genre").getAsString() : "Action";
                    movie.setGenre(fullGenre.split(",")[0].trim());
                    
                    String fullLanguage = movieJson.has("Language") ? movieJson.get("Language").getAsString() : "English";
                    movie.setLanguage(fullLanguage.split(",")[0].trim());
                    
                    int duration = 120;
                    if (movieJson.has("Runtime")) {
                        try {
                            duration = Integer.parseInt(movieJson.get("Runtime").getAsString().replaceAll("[^0-9]", ""));
                        } catch (Exception e) {}
                    }
                    movie.setDuration(duration);
                    
                    String plot = movieJson.has("Plot") ? movieJson.get("Plot").getAsString() : "";
                    movie.setDescription(plot.equalsIgnoreCase("N/A") ? "" : plot);
                    
                    String poster = movieJson.has("Poster") ? movieJson.get("Poster").getAsString() : "";
                    movie.setPosterUrl(poster.equalsIgnoreCase("N/A") ? "" : poster);
                    
                    if (movieDAO.addMovie(movie)) {
                        List<Movie> addedList = movieDAO.searchMovies(null, null, title);
                        if (!addedList.isEmpty()) {
                            Movie addedMovie = addedList.get(0);
                            
                            com.moviebooking.dao.TheaterDAO theaterDAO = new com.moviebooking.dao.TheaterDAO();
                            List<com.moviebooking.model.Theater> theaters = theaterDAO.getAllTheaters();
                            int theaterId = theaters.isEmpty() ? 1 : theaters.get(0).getTheaterId();

                            com.moviebooking.dao.ShowDAO showDAO = new com.moviebooking.dao.ShowDAO();
                            com.moviebooking.model.Show show = new com.moviebooking.model.Show();
                            show.setMovieId(addedMovie.getMovieId());
                            show.setTheaterId(theaterId);
                            show.setShowDate(java.sql.Date.valueOf(java.time.LocalDate.now().plusDays(1)));
                            show.setShowTime(java.sql.Time.valueOf("18:00:00"));
                            show.setTicketPrice(250.00);
                            showDAO.addShow(show);
                        }
                    }
                }
                movies = movieDAO.searchMovies(genre, language, keyword);
            }
        }

        List<Movie> allMovies = movieDAO.getAllMovies();

        Set<String> genres = new HashSet<>();
        Set<String> languages = new HashSet<>();
        for (Movie m : allMovies) {
            if (m.getGenre() != null) genres.add(m.getGenre().trim());
            if (m.getLanguage() != null) languages.add(m.getLanguage().trim());
        }

        request.setAttribute("movies", movies);
        request.setAttribute("genres", genres);
        request.setAttribute("languages", languages);
        
        request.getRequestDispatcher("/jsp/movies.jsp").forward(request, response);
    }
}

