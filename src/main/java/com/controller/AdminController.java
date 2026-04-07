package com.controller;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.dao.AdminDAO;
import com.model.AdminModel;

@WebServlet("/AdminController")
public class AdminController extends HttpServlet  {
	
		private static final long serialVersionUID = 1L;
			protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
				String username=request.getParameter("username");
				String password=request.getParameter("password");
				AdminModel a=new AdminModel();
				a.setUsername(username);
				a.setPassword(password);
				AdminDAO ad=new AdminDAO();
				 AdminModel admin = ad.adminLogin(username, password);
			        if(admin != null){
			            // Login successful → save admin info in session
			            HttpSession session = request.getSession();
			            session.setAttribute("admin", admin);
			            response.sendRedirect("admindashboard.jsp");
			        } else {
			            // Login failed → redirect back with error
			            response.sendRedirect("adminlogin.jsp?error=1");
			        }
			}

		}


	
	
	
	   


