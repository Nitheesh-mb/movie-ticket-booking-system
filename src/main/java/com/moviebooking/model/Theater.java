package com.moviebooking.model;

public class Theater {
    private int theaterId;
    private String name;
    private String location;
    private int totalSeats;
    private int seatRows;
    private int seatCols;

    public Theater() {}

    public Theater(int theaterId, String name, String location, int totalSeats, int seatRows, int seatCols) {
        this.theaterId = theaterId;
        this.name = name;
        this.location = location;
        this.totalSeats = totalSeats;
        this.seatRows = seatRows;
        this.seatCols = seatCols;
    }

    public int getTheaterId() { return theaterId; }
    public void setTheaterId(int theaterId) { this.theaterId = theaterId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }

    public int getSeatRows() { return seatRows; }
    public void setSeatRows(int seatRows) { this.seatRows = seatRows; }

    public int getSeatCols() { return seatCols; }
    public void setSeatCols(int seatCols) { this.seatCols = seatCols; }
}

