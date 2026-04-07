package com.controller;

import java.io.IOException;

import com.dao.PharmacyDAO;
import com.model.PharmacyStaff;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AddStaffController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Read form parameters
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String contact_number = request.getParameter("contact_number");

        // Create new PharmacyStaff object
        PharmacyStaff staff = new PharmacyStaff();
        staff.setUsername(username);
        staff.setPassword(password);
        staff.setName(name);
        staff.setContact_number(contact_number);

        // Insert into DB
        PharmacyDAO dao = new PharmacyDAO();
        boolean inserted = dao.addStaff(staff);

        // Redirect based on result
        if (inserted) {
            response.sendRedirect("managestaff.jsp?msg=added");
        } else {
            response.sendRedirect("add_staff.jsp?error=fail");
        }
	}

}
