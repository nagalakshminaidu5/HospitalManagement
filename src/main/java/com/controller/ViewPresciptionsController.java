package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.PharmacyDAO;
import com.model.PharmacyStaff;
import com.model.Prescription;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class ViewPresciptionsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		if (session == null) {
		    response.sendRedirect("pharmacy_login.jsp");
		    return;
		}
		PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");

		
		
		
//		HttpSession session = request.getSession(false);
//	        PharmacyStaff staff = (PharmacyStaff) session.getAttribute("pharmacy");
	        if (staff == null) {
	            response.sendRedirect("pharmacy_login.jsp");
	            return;
	        }
	        String patientIdStr = request.getParameter("patient_id");
	        if (patientIdStr == null) {
	            response.sendRedirect("view_patients.jsp");
	            return;
	        }
	        int patientId = Integer.parseInt(patientIdStr);
	        PharmacyDAO dao = new PharmacyDAO();
	        List<Prescription> prescriptions = dao.getPrescriptionsByPatient(patientId);
	        request.setAttribute("prescriptions", prescriptions);
	        request.setAttribute("patient_id", patientId);
	        RequestDispatcher rd = request.getRequestDispatcher("pharmacy_view_prescriptions.jsp");
	        rd.forward(request, response);
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {
	    doGet(request, response);
	}

}
