package com.controller;

import java.io.IOException;

import com.dao.DoctorPrescriptionDAO;
import com.model.AppointmentDetailModel;
import com.model.DoctorModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class DoctorPrescriptionController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
        DoctorModel doctor = (DoctorModel) session.getAttribute("doctor");

        if(doctor == null) {
            response.sendRedirect("doctorlogin.jsp");
            return;
        }

        int appointmentId = Integer.parseInt(request.getParameter("appointment_id"));

        DoctorPrescriptionDAO dao = new DoctorPrescriptionDAO();
        AppointmentDetailModel prescription = dao.getPrescriptionByAppointment(appointmentId);

        if(prescription == null) {
            request.setAttribute("errorMessage", "Prescription not found.");
        } else {
            request.setAttribute("prescription", prescription);
        }

        RequestDispatcher rd = request.getRequestDispatcher("doctor_view_prescription.jsp");
        rd.forward(request, response);
	}

}

