package com.moviebooking.servlet;

import com.moviebooking.dao.TheaterDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/delete-theater")
public class DeleteTheaterServlet extends HttpServlet {

    private final TheaterDAO theaterDAO = new TheaterDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("theaterId");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/theaters?error=No theater selected.");
            return;
        }

        try {
            int theaterId = Integer.parseInt(idParam);
            if (theaterDAO.deleteTheater(theaterId)) {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?success=Theater deleted successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Failed to delete theater.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/theaters?error=Invalid theater ID.");
        }
    }
}

