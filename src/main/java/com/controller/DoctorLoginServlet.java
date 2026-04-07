package com.controller;

import java.io.IOException;

import com.dao.DoctorDAO;
import com.model.DoctorModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/DoctorLoginServlet")
public class DoctorLoginServlet extends HttpServlet {

private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
        String password = request.getParameter("password");

        DoctorDAO dao = new DoctorDAO();
        DoctorModel doctor = dao.loginDoctor(username, password);

        if (doctor != null) {
            HttpSession session = request.getSession();
            session.setAttribute("doctor", doctor);
            response.sendRedirect("DoctorAppointmentController");

            //response.sendRedirect("doctor_appointments.jsp"); // Redirect to doctor's appointments page
        } else {
            request.setAttribute("errorMessage", "Invalid username or password!");
            RequestDispatcher rd = request.getRequestDispatcher("doctorlogin.jsp");
            rd.forward(request, response);
        }
	}

}