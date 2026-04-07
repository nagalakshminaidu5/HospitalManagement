package com.controller;

import java.io.IOException;

import com.dao.DoctorDAO;
import com.model.DoctorModel;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

public class AddDoctorsController extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		String firstName = request.getParameter("first_name");
		String lastName = request.getParameter("last_name");
		String specialty = request.getParameter("specialty");
		String qualification = request.getParameter("qualification");
		int experience = Integer.parseInt(request.getParameter("experience"));
		String gender = request.getParameter("gender");
		String contactNumber = request.getParameter("contact_number");
		String email = request.getParameter("email");
		int departmentId = Integer.parseInt(request.getParameter("department_id"));

		DoctorModel doctor = new DoctorModel();
		doctor.setUsername(username);
		doctor.setPassword(password);
		doctor.setFirst_name(firstName);
		doctor.setLast_name(lastName);
		doctor.setSpecialty(specialty);
		doctor.setQualification(qualification);
		doctor.setExperience(experience);
		doctor.setGender(gender);
		doctor.setContact_number(contactNumber);
		doctor.setEmail(email);
		DoctorDAO dao = new DoctorDAO();
		String status = dao.addDoctor(doctor, departmentId);
		if ("success".equals(status)) {
			System.out.println("Doctor added successfully!");
			RequestDispatcher rd = request.getRequestDispatcher("/ViewDoctorController?u=" + departmentId);
			rd.forward(request, response);
		} else {
			System.out.println("Something went wrong while adding doctor.");
			RequestDispatcher rd = request.getRequestDispatcher("/add_doctor.jsp");
			rd.forward(request, response);
		}
	}

}

