package com.dao;

import java.sql.Connection;

import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.model.AdminModel;
import com.utility.DB.DBConnection;

public class AdminDAO {
	Connection con=null;
	AdminModel admin = null;
	public AdminModel adminLogin(String username, String password) {
		try {
			DBConnection dbc=new DBConnection();
			con=dbc.getConnection();
			PreparedStatement ps=con.prepareStatement("select * from admin where username = ? and password = ?");
			 ps.setString(1, username);
	         ps.setString(2, password);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				admin = new AdminModel();
                admin.setAdmin_id(rs.getInt("admin_id")); // adjust column name
                admin.setUsername(rs.getString("username"));
			}
		}catch(Exception e) {
			System.out.println(e);
		}
		return admin;
	}
}
	