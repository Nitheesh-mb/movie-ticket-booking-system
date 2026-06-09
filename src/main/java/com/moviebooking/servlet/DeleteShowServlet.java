package com.moviebooking.servlet;

import com.moviebooking.dao.ShowDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/admin/delete-show")
public class DeleteShowServlet extends HttpServlet {

    private final ShowDAO showDAO = new ShowDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String idParam = request.getParameter("showId");
        if (idParam == null) {
            response.sendRedirect(request.getContextPath() + "/admin/shows?error=No show selected.");
            return;
        }

        try {
            int showId = Integer.parseInt(idParam);
            if (showDAO.deleteShow(showId)) {
                response.sendRedirect(request.getContextPath() + "/admin/shows?success=Show deleted successfully!");
            } else {
                response.sendRedirect(request.getContextPath() + "/admin/shows?error=Failed to delete show.");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/admin/shows?error=Invalid show ID.");
        }
    }
}

