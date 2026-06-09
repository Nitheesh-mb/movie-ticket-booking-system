package com.moviebooking.servlet;

import com.moviebooking.dao.TheaterDAO;
import com.moviebooking.model.Theater;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/edit-theater")
public class EditTheaterServlet extends HttpServlet {

    private final TheaterDAO theaterDAO = new TheaterDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("theaterId");
        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String rowsParam = request.getParameter("seatRows");
        String colsParam = request.getParameter("seatCols");

        if (idParam == null || name == null || name.trim().isEmpty() || rowsParam == null || colsParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Invalid inputs.");
            return;
        }

        try {
            int theaterId = Integer.parseInt(idParam);
            int rows = Integer.parseInt(rowsParam);
            int cols = Integer.parseInt(colsParam);
            int totalSeats = rows * cols;

            Theater theater = theaterDAO.getTheaterById(theaterId);
            if (theater == null) {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Theater not found.");
                return;
            }

            theater.setName(name.trim());
            theater.setLocation(location);
            theater.setSeatRows(rows);
            theater.setSeatCols(cols);
            theater.setTotalSeats(totalSeats);

            if (theaterDAO.updateTheater(theater)) {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?success=Theater updated successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Failed to update theater.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Invalid parameters.");
        }
    }
}

