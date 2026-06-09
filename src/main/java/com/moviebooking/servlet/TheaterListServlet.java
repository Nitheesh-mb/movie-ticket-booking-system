package com.moviebooking.servlet;

import com.moviebooking.dao.TheaterDAO;
import com.moviebooking.model.Theater;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/theaters")
public class TheaterListServlet extends HttpServlet {

    private final TheaterDAO theaterDAO = new TheaterDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Theater> theaters = theaterDAO.getAllTheaters();
        request.setAttribute("theaters", theaters);
        request.getRequestDispatcher("/jsp/manageTheaters.jsp").forward(request, response);
    }
}

