package com.bloodbank.servlet;


import com.bloodbank.dao.DonorDAO;
import com.bloodbank.model.Donor;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;


public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String bloodGroup = request.getParameter("bloodGroup");
        String age = request.getParameter("age");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String gender = request.getParameter("gender");

        Donor donor = new Donor();
        donor.setName(name);
        donor.setEmail(email);
        donor.setPassword(password);
        donor.setBloodGroup(bloodGroup);
        donor.setAge(Integer.parseInt(age));
        donor.setPhone(phone);
        donor.setAddress(address);
        donor.setGender(gender);

        DonorDAO donorDAO = new DonorDAO();
        boolean success = donorDAO.addDonor(donor);

        if (success) {
            response.sendRedirect("jsp/login.jsp?registered=1");
        } else {
            response.sendRedirect("jsp/register.jsp?error=1");
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("jsp/register.jsp");
    }
}