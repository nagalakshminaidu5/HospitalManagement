package com.controller;

import java.io.IOException;

import com.dao.PharmacyDAO;
import com.model.PharmacyStaff;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PharmacyLoginController")
public class PharmacyLoginController extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
        String password = request.getParameter("password");

        PharmacyDAO dao = new PharmacyDAO();
        PharmacyStaff staff = dao.login(username, password);

        if (staff != null) {
            request.getSession().setAttribute("pharmacy", staff);
            response.sendRedirect("pharmacy_dashboard.jsp");
        } else {
            response.sendRedirect("pharmacy_login.jsp?error=1");
        }
	}

}
