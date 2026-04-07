package com.controller;

import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import com.dao.PatientDAO;
import com.model.PatientsModel;

@WebServlet("/PatientLoginServlet")
public class PatientLoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
        String password = request.getParameter("password");

        PatientsModel p = new PatientsModel();
        p.setUsername(username);
        p.setPassword(password);

        PatientDAO dao = new PatientDAO();
        String status = dao.patientLogin(p);

        if (status.equals("success")) {
        	HttpSession session = request.getSession();
        	session.setAttribute("patient", p);
        
        	session.setAttribute("patient_id", p.getPatient_id());
        	session.setAttribute("patient_name", p.getFirst_name());
            request.getSession().setAttribute("patient", p);
            RequestDispatcher rd = request.getRequestDispatcher("view_departments.jsp");
            rd.forward(request, response);
        } else {
        	RequestDispatcher rd = request.getRequestDispatcher("/patient/patientLogin.jsp");
        	rd.forward(request, response);
        }
    
	}

}


