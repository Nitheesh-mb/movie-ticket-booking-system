package com.moviebooking.servlet;

import com.google.gson.JsonObject;
import com.moviebooking.util.OMDbService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/fetch-movie-info")
public class FetchMovieInfoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String title = request.getParameter("title");
        if (title == null || title.trim().isEmpty()) {
            response.getWriter().write("{\"success\":false,\"message\":\"Title parameter is missing.\"}");
            return;
        }

        JsonObject movieJson = OMDbService.fetchMovieByTitle(title.trim());
        if (movieJson != null && "True".equalsIgnoreCase(movieJson.get("Response").getAsString())) {
            JsonObject result = new JsonObject();
            result.addProperty("success", true);
            result.addProperty("title", movieJson.get("Title").getAsString());
            
            // Extract primary genre (comma-separated, get first)
            String fullGenre = movieJson.has("Genre") ? movieJson.get("Genre").getAsString() : "";
            String primaryGenre = "Action";
            if (!fullGenre.trim().isEmpty() && !fullGenre.equalsIgnoreCase("N/A")) {
                primaryGenre = fullGenre.split(",")[0].trim();
            }
            result.addProperty("genre", primaryGenre);

            // Extract primary language (comma-separated, get first)
            String fullLanguage = movieJson.has("Language") ? movieJson.get("Language").getAsString() : "";
            String primaryLanguage = "English";
            if (!fullLanguage.trim().isEmpty() && !fullLanguage.equalsIgnoreCase("N/A")) {
                primaryLanguage = fullLanguage.split(",")[0].trim();
            }
            result.addProperty("language", primaryLanguage);

            // Parse runtime duration string like "152 min" to integer
            String runtimeStr = movieJson.has("Runtime") ? movieJson.get("Runtime").getAsString() : "";
            int duration = 120;
            if (!runtimeStr.trim().isEmpty() && !runtimeStr.equalsIgnoreCase("N/A")) {
                try {
                    duration = Integer.parseInt(runtimeStr.replaceAll("[^0-9]", ""));
                } catch (Exception e) {
                    // fallback to 120
                }
            }
            result.addProperty("duration", duration);

            // Extract description / plot
            String plot = movieJson.has("Plot") ? movieJson.get("Plot").getAsString() : "";
            if (plot.equalsIgnoreCase("N/A")) {
                plot = "";
            }
            result.addProperty("description", plot);

            // Extract poster URL
            String poster = movieJson.has("Poster") ? movieJson.get("Poster").getAsString() : "";
            if (poster.equalsIgnoreCase("N/A")) {
                poster = "";
            }
            result.addProperty("posterUrl", poster);
            
            response.getWriter().write(result.toString());
        } else {
            String errorMsg = (movieJson != null && movieJson.has("Error")) ? 
                    movieJson.get("Error").getAsString() : "Movie not found on OMDb.";
            response.getWriter().write("{\"success\":false,\"message\":\"" + errorMsg + "\"}");
        }
    }
}
