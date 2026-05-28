package com.bloodbank.servlet;


import com.bloodbank.dao.AdminDAO;
import com.bloodbank.dao.DonorDAO;
import com.bloodbank.model.Admin;
import com.bloodbank.model.Donor;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


public class LoginServlet extends HttpServlet {

    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        HttpSession session = request.getSession();

        if (role.equals("admin")) {
            AdminDAO adminDAO = new AdminDAO();
            Admin admin = adminDAO.validateAdmin(username, password);
            if (admin != null) {
                session.setAttribute("admin", admin);
                session.setAttribute("role", "admin");
                response.sendRedirect("jsp/dashboard.jsp");
            } else {
                response.sendRedirect("jsp/login.jsp?error=1");
            }
        } else {
            DonorDAO donorDAO = new DonorDAO();
            Donor donor = donorDAO.getDonorByEmail(username);
            if (donor != null && donor.getPassword().equals(password)) {
                session.setAttribute("donor", donor);
                session.setAttribute("role", "donor");
                response.sendRedirect("jsp/donorDashboard.jsp");
            } else {
                response.sendRedirect("jsp/login.jsp?error=1");
            }
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("jsp/login.jsp");
    }
}