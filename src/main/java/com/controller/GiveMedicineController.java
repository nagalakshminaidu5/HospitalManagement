package com.controller;

import java.io.IOException;

import com.dao.PharmacyDAO;
import com.model.PharmacyStaff;

import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class GiveMedicineController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 HttpSession session = request.getSession();
	        PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
	        if (staff == null) {
	            response.sendRedirect("pharmacy_login.jsp");
	            return;
	        }
	        int detailId = Integer.parseInt(request.getParameter("detail_id"));
	        int patientId = Integer.parseInt(request.getParameter("patient_id"));
	        int quantity = Integer.parseInt(request.getParameter("quantity"));
	        PharmacyDAO dao = new PharmacyDAO();
	        System.out.println(patientId);
	        System.out.println(detailId);
	        System.out.println(quantity);
	        boolean success = dao.giveMedicine(detailId, patientId, quantity);
	        if (success) {
	            response.sendRedirect("ViewPrescriptionsController"); 

	        } else {
	            response.getWriter().println("Error: Could not give medicine.");
	        }


	}
}

