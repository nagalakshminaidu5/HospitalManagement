package com.controller;

import java.io.IOException;

import com.dao.PatientDAO;
import com.model.PatientsModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class RegisterController  extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String firstName = request.getParameter("first_name");
		String lastName = request.getParameter("last_name");
		String email = request.getParameter("email");
		String contactNumber =request.getParameter("contact_number");
		int age = Integer.parseInt(request.getParameter("age"));
		String gender = request.getParameter("gender");
		String address = request.getParameter("address");
		String medicalHistory = request.getParameter("medical_history");
		PatientsModel p=new PatientsModel();
		p.setUsername(username);
		p.setPassword(password);
		p.setFirst_name(firstName);
		p.setLast_name(lastName);
		p.setEmail(email);
		p.setContact_number(contactNumber);
		p.setAge(age);
		p.setGender(gender);
		p.setAddress(address);
		p.setMedical_history(medicalHistory);
		PatientDAO pd=new PatientDAO();
		String status=pd.registerPatient(p);
		if(status.equals("success")) {
			System.out.println("insertion successful!!!!");
			RequestDispatcher rd= request.getRequestDispatcher("patientlogin.jsp");
			rd.forward(request, response);
		}else {
			System.out.println("somthing went wrong");
			RequestDispatcher rd= request.getRequestDispatcher("patientreg.jsp");
			rd.forward(request, response);
		}
	}

}

