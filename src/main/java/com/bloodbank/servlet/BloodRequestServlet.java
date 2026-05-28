package com.bloodbank.servlet;

import com.bloodbank.dao.BloodRequestDAO;
import com.bloodbank.dao.BloodStockDAO;
import com.bloodbank.model.BloodRequest;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


public class BloodRequestServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action.equals("add")) {
            String patientName = request.getParameter("patientName");
            String bloodGroup = request.getParameter("bloodGroup");
            int unitsRequired = Integer.parseInt(request.getParameter("unitsRequired"));
            String hospital = request.getParameter("hospital");
            String contact = request.getParameter("contact");
            String reason = request.getParameter("reason");

            BloodRequest br = new BloodRequest();
            br.setPatientName(patientName);
            br.setBloodGroup(bloodGroup);
            br.setUnitsRequired(unitsRequired);
            br.setHospital(hospital);
            br.setContact(contact);
            br.setReason(reason);

            BloodRequestDAO dao = new BloodRequestDAO();
            boolean success = dao.addRequest(br);

            if (success) {
                response.sendRedirect("jsp/requestSuccess.jsp");
            } else {
                response.sendRedirect("jsp/bloodRequest.jsp?error=1");
            }

        } else if (action.equals("approve")) {
            int id = Integer.parseInt(request.getParameter("id"));
            String bloodGroup = request.getParameter("bloodGroup");
            int units = Integer.parseInt(request.getParameter("units"));

            BloodRequestDAO requestDAO = new BloodRequestDAO();
            BloodStockDAO stockDAO = new BloodStockDAO();

            boolean reduced = stockDAO.reduceStock(bloodGroup, units);
            if (reduced) {
                requestDAO.updateStatus(id, "APPROVED");
                response.sendRedirect("jsp/manageRequests.jsp?success=1");
            } else {
                response.sendRedirect("jsp/manageRequests.jsp?error=insufficient");
            }

        } else if (action.equals("reject")) {
            int id = Integer.parseInt(request.getParameter("id"));
            BloodRequestDAO dao = new BloodRequestDAO();
            dao.updateStatus(id, "REJECTED");
            response.sendRedirect("jsp/manageRequests.jsp");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        BloodRequestDAO dao = new BloodRequestDAO();
        request.setAttribute("requests", dao.getAllRequests());
        request.getRequestDispatcher("jsp/manageRequests.jsp").forward(request, response);
    }
}