package com.moviebooking.model;

import java.sql.Date;
import java.sql.Time;

public class Show {
    private int showId;
    private int movieId;
    private int theaterId;
    private Date showDate;
    private Time showTime;
    private double ticketPrice;

    private String movieTitle;
    private String theaterName;
    private String theaterLocation;
    private String moviePosterUrl;

    public Show() {}

    public Show(int showId, int movieId, int theaterId, Date showDate, Time showTime, double ticketPrice) {
        this.showId = showId;
        this.movieId = movieId;
        this.theaterId = theaterId;
        this.showDate = showDate;
        this.showTime = showTime;
        this.ticketPrice = ticketPrice;
    }

    public int getShowId() { return showId; }
    public void setShowId(int showId) { this.showId = showId; }

    public int getMovieId() { return movieId; }
    public void setMovieId(int movieId) { this.movieId = movieId; }

    public int getTheaterId() { return theaterId; }
    public void setTheaterId(int theaterId) { this.theaterId = theaterId; }

    public Date getShowDate() { return showDate; }
    public void setShowDate(Date showDate) { this.showDate = showDate; }

    public Time getShowTime() { return showTime; }
    public void setShowTime(Time showTime) { this.showTime = showTime; }

    public double getTicketPrice() { return ticketPrice; }
    public void setTicketPrice(double ticketPrice) { this.ticketPrice = ticketPrice; }

    public String getMovieTitle() { return movieTitle; }
    public void setMovieTitle(String movieTitle) { this.movieTitle = movieTitle; }

    public String getTheaterName() { return theaterName; }
    public void setTheaterName(String theaterName) { this.theaterName = theaterName; }

    public String getTheaterLocation() { return theaterLocation; }
    public void setTheaterLocation(String theaterLocation) { this.theaterLocation = theaterLocation; }

    public String getMoviePosterUrl() { return moviePosterUrl; }
    public void setMoviePosterUrl(String moviePosterUrl) { this.moviePosterUrl = moviePosterUrl; }

    public String getFormattedTime() {
        if (showTime == null) return "";
        java.time.LocalTime lt = showTime.toLocalTime();
        return lt.format(java.time.format.DateTimeFormatter.ofPattern("hh:mm a"));
    }
}

