package com.controller;

import java.io.IOException;

import com.dao.PharmacyDAO;
import com.model.PharmacyStaff;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class UpdataStaffController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// 1️⃣ Read form parameters
        int staff_id = Integer.parseInt(request.getParameter("staff_id"));
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String contact_number = request.getParameter("contact_number");

        // 2️⃣ Set values into PharmacyStaff object
        PharmacyStaff staff = new PharmacyStaff();
        staff.setStaff_id(staff_id);
        staff.setUsername(username);
        staff.setPassword(password);
        staff.setName(name);
        staff.setContact_number(contact_number);

        // 3️⃣ Call DAO to update
        PharmacyDAO dao = new PharmacyDAO();
        boolean updated = dao.updateStaff(staff);

        // 4️⃣ Redirect based on success
        if (updated) {
            response.sendRedirect("managestaff.jsp?msg=updated");
        } else {
            response.sendRedirect("edit_staff.jsp?staff_id=" + staff_id + "&error=updatefail");
        }
	}

}

