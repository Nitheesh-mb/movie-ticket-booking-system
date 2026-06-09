package com.moviebooking.model;

import java.sql.Timestamp;

public class Movie {
    private int movieId;
    private String title;
    private String genre;
    private String language;
    private int duration;
    private String description;
    private String posterUrl;
    private double avgRating;
    private Timestamp createdAt;

    public Movie() {}

    public Movie(int movieId, String title, String genre, String language, int duration,
                 String description, String posterUrl, double avgRating, Timestamp createdAt) {
        this.movieId = movieId;
        this.title = title;
        this.genre = genre;
        this.language = language;
        this.duration = duration;
        this.description = description;
        this.posterUrl = posterUrl;
        this.avgRating = avgRating;
        this.createdAt = createdAt;
    }

    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getGenre() { return genre; }
    public void setGenre(String genre) { this.genre = genre; }

    public String getLanguage() { return language; }
    public void setLanguage(String language) { this.language = language; }

    public int getDuration() { return duration; }
    public void setDuration(int duration) { this.duration = duration; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getPosterUrl() { return posterUrl; }
    public void setPosterUrl(String posterUrl) { this.posterUrl = posterUrl; }

    public double getAvgRating() { return avgRating; }
    public void setAvgRating(double avgRating) { this.avgRating = avgRating; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public String getFormattedDuration() {
        int hours = duration / 60;
        int mins = duration % 60;
        return hours + "h " + mins + "m";
    }
}

