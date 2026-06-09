package com.moviebooking.servlet;

import com.moviebooking.dao.TheaterDAO;
import com.moviebooking.model.Theater;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/add-theater")
public class AddTheaterServlet extends HttpServlet {

    private final TheaterDAO theaterDAO = new TheaterDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String rowsParam = request.getParameter("seatRows");
        String colsParam = request.getParameter("seatCols");

        if (name == null || name.trim().isEmpty() || rowsParam == null || colsParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Invalid inputs. Theater not added.");
            return;
        }

        try {
            int rows = Integer.parseInt(rowsParam);
            int cols = Integer.parseInt(colsParam);
            int totalSeats = rows * cols;

            Theater theater = new Theater();
            theater.setName(name.trim());
            theater.setLocation(location);
            theater.setSeatRows(rows);
            theater.setSeatCols(cols);
            theater.setTotalSeats(totalSeats);

            if (theaterDAO.addTheater(theater)) {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?success=Theater added successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Failed to add theater.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Rows and Columns must be valid numbers.");
        }
    }
}

