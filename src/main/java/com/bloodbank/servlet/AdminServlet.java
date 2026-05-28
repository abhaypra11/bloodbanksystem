package com.bloodbank.servlet;

import com.bloodbank.dao.BloodStockDAO;
import com.bloodbank.dao.DonorDAO;
import com.bloodbank.dao.BloodRequestDAO;
import com.bloodbank.model.Admin;
import jakarta.servlet.ServletException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class AdminServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("admin");

        if (admin == null) {
            response.sendRedirect("jsp/login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if (action == null || action.equals("dashboard")) {
            DonorDAO donorDAO = new DonorDAO();
            BloodStockDAO stockDAO = new BloodStockDAO();
            BloodRequestDAO requestDAO = new BloodRequestDAO();

            request.setAttribute("donors", donorDAO.getAllDonors());
            request.setAttribute("stock", stockDAO.getAllStock());
            request.setAttribute("requests", requestDAO.getAllRequests());
            request.setAttribute("pendingRequests",
                requestDAO.getRequestsByStatus("PENDING"));

            request.getRequestDispatcher("jsp/dashboard.jsp")
                .forward(request, response);

        } else if (action.equals("donors")) {
            DonorDAO donorDAO = new DonorDAO();
            request.setAttribute("donors", donorDAO.getAllDonors());
            request.getRequestDispatcher("jsp/donors.jsp")
                .forward(request, response);

        } else if (action.equals("stock")) {
            BloodStockDAO stockDAO = new BloodStockDAO();
            request.setAttribute("stock", stockDAO.getAllStock());
            request.getRequestDispatcher("jsp/stock.jsp")
                .forward(request, response);

        } else if (action.equals("logout")) {
            session.invalidate();
            response.sendRedirect("jsp/login.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action.equals("updateStock")) {
            String bloodGroup = request.getParameter("bloodGroup");
            int units = Integer.parseInt(request.getParameter("units"));
            BloodStockDAO stockDAO = new BloodStockDAO();
            stockDAO.updateStock(bloodGroup, units);
            response.sendRedirect("admin?action=stock");
        }
    }
}