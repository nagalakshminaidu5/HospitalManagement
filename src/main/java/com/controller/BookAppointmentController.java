package com.controller;

import java.io.IOException;
import java.sql.Date;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.dao.AppointmentDAO;
import com.model.AppointmentModel;
import com.model.PatientsModel;

@WebServlet("/BookAppointment")
public class BookAppointmentController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session = request.getSession(false);
		PatientsModel patient = (PatientsModel) session.getAttribute("patient");
		    if (patient == null) {
		        response.sendRedirect("patientlogin.jsp");
		        return;
		    }

		    int doctorId = Integer.parseInt(request.getParameter("doctor_id"));
		    String date = request.getParameter("appointment_date");
		    String time = request.getParameter("appointment_time");
		    String purpose = request.getParameter("purpose");

		    AppointmentModel a = new AppointmentModel();
		    a.setPatient_id(patient.getPatient_id());
		    a.setDoctor_id(doctorId);
		    a.setAppointment_date(date);
		    a.setAppointment_time(time);
		    a.setPurpose(purpose);

		    AppointmentDAO dao = new AppointmentDAO();
		    String status = dao.bookAppointment(a);
		    if ("success".equals(status)) {
	            request.setAttribute("successMessage", "Your appointment has been booked successfully!");
	            request.getRequestDispatcher("my_appointments.jsp").forward(request, response);
	            return;
	        }

	        // Handle errors (slot_taken or fail)
	        if ("slot_taken".equals(status)) {
	            request.setAttribute("errorMessage", "Sorry! This slot is already booked.");
	        } else {
	            request.setAttribute("errorMessage", "Failed to book appointment.");
	        }

	        // Pass doctor and date as request attributes
	        request.setAttribute("doctor_id", doctorId);
	        request.setAttribute("appointment_date", date);

	        request.getRequestDispatcher("schedule.jsp").forward(request, response);
	    

//		    if ("success".equals(status)) {
//		        request.setAttribute("successMessage", "Your appointment has been booked successfully!");
//		        RequestDispatcher rd = request.getRequestDispatcher("my_appointments.jsp");
//		        rd.forward(request, response);
//		    } else if ("slot_taken".equals(status)) {
//		        request.setAttribute("errorMessage", "Sorry! This slot is already booked. Please choose another slot.");
//		        RequestDispatcher rd = request.getRequestDispatcher("schedule.jsp?doctor_id=" + doctorId + "&appointment_date=" + date);
//		        rd.forward(request, response);
//		    } else {
//		        request.setAttribute("errorMessage", "Failed to book appointment. Try again.");
//		        RequestDispatcher rd = request.getRequestDispatcher("schedule.jsp?doctor_id=" + doctorId + "&appointment_date=" + date);
//		        rd.forward(request, response);
//		    }
//			RequestDispatcher rd = request
//					.getRequestDispatcher("schedule.jsp?doctor_id=" + doctorId + "&appointment_date=" + date);
//			rd.forward(request, response);

		}
}
