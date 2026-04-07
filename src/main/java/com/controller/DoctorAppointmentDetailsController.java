package com.controller;

import java.io.IOException;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.dao.DoctorAppointmentDAO;
import com.model.AppointmentDetailModel;
import com.model.AppointmentModel;
import com.model.DoctorModel;

@WebServlet("/SaveAppointmentDetails")
public class DoctorAppointmentDetailsController extends HttpServlet {

	private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        DoctorModel doctor = (DoctorModel) session.getAttribute("doctor");

		if (doctor == null) {
			response.sendRedirect("doctorlogin.jsp");
			return;
		}

		int appointmentId = Integer.parseInt(request.getParameter("appointment_id"));

		DoctorAppointmentDAO dao = new DoctorAppointmentDAO();
		AppointmentModel appointment = dao.getAppointmentById(appointmentId);

		request.setAttribute("appointment", appointment);

		RequestDispatcher rd = request.getRequestDispatcher("doctor_appointment_details.jsp");
		rd.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    	HttpSession session = request.getSession(false);
        if(session == null || session.getAttribute("doctor") == null) {
            response.sendRedirect("doctorlogin.jsp");
            return;
        }

        int appointmentId = Integer.parseInt(request.getParameter("appointment_id"));
        String problem = request.getParameter("problem_description");
        String tablets = request.getParameter("prescribed_tablets");

        AppointmentDetailModel details = new AppointmentDetailModel();
        details.setAppointment_id(appointmentId);
        details.setProblem_description(problem);
        details.setPrescribed_tablets(tablets);

        DoctorAppointmentDAO dao = new DoctorAppointmentDAO();
        boolean saved = dao.completeAppointment(details);

        HttpSession doctorSession = request.getSession();
        if(saved) {
            doctorSession.setAttribute("successMessage", "Appointment marked as completed.");
        } else {
            doctorSession.setAttribute("errorMessage", "Failed to save appointment details.");
        }

        // Redirect back to doctor appointments page
        response.sendRedirect("DoctorAppointmentController"); 
    

    }
}


//@WebServlet("/DoctorAppointmentDetailsController")
//public class DoctorAppointmentDetailsController extends HttpServlet {
//	private static final long serialVersionUID = 1L;
//
//	
//	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		int appointmentId = Integer.parseInt(request.getParameter("appointment_id"));
//
//        DoctorAppointmentDAO dao = new DoctorAppointmentDAO();
//        AppointmentModel appointment = dao.getAppointmentById(appointmentId);
//
//        request.setAttribute("appointment", appointment);
//        request.getRequestDispatcher("doctor_appointment_details.jsp")
//               .forward(request, response);
//	}
//
//	
//	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
//		AppointmentDetailsModel details = new AppointmentDetailsModel();
//		details.setAppointment_id(Integer.parseInt(request.getParameter("appointment_id")));
//		details.setProblem_description(request.getParameter("problem_description"));
//		details.setPrescribed_tablets(request.getParameter("prescribed_tablets"));
//
//		DoctorAppointmentDAO dao = new DoctorAppointmentDAO();
//		dao.completeAppointment(details);
//
//		response.sendRedirect("DoctorAppointmentController");
//	}
//
//}


