package com.controller;

import java.io.IOException;
import java.util.List;

import com.dao.DoctorAppointmentDAO;
import com.model.AppointmentDetailModel;
import com.model.AppointmentModel;
import com.model.DoctorModel;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DoctorAppointments")
public class DoctorAppointmentController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // ===========================
    // LOAD APPOINTMENTS
    // ===========================
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect(request.getContextPath() + "/doctorlogin.jsp");
            return;
        }

        DoctorModel doctor = (DoctorModel) session.getAttribute("doctor");

        if (doctor == null) {
            response.sendRedirect(request.getContextPath() + "/doctorlogin.jsp");
            return;
        }

        DoctorAppointmentDAO dao = new DoctorAppointmentDAO();
        List<AppointmentModel> appointments =
                dao.getAppointmentsByDoctor(doctor.getDoctor_id());

        request.setAttribute("appointments", appointments);

        RequestDispatcher rd =
                request.getRequestDispatcher("doctor_appointments.jsp");
        rd.forward(request, response);
    }

    // ===========================
    // SAVE APPOINTMENT DETAILS
    // ===========================
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int appointmentId =
                    Integer.parseInt(request.getParameter("appointment_id"));

            String problem =
                    request.getParameter("problem_description");

            String tablets =
                    request.getParameter("prescribed_tablets");

            AppointmentDetailModel details =
                    new AppointmentDetailModel();

            details.setAppointment_id(appointmentId);
            details.setProblem_description(problem);
            details.setPrescribed_tablets(tablets);

            DoctorAppointmentDAO dao =
                    new DoctorAppointmentDAO();

            boolean saved =
                    dao.saveAppointmentDetails(details);

            if (saved) {
                request.setAttribute("successMessage",
                        "Appointment marked as completed.");
            } else {
                request.setAttribute("errorMessage",
                        "Failed to save details.");
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage",
                    "Something went wrong!");
            e.printStackTrace();
        }

        doGet(request, response); // Refresh page
    }
}