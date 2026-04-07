package com.dao;

import java.sql.*;
import java.util.*;

import com.model.DepartmentModel;
import com.utility.DB.DBConnection;

public class DepartmentDAO {
	Connection con = null;
	String status = "fail";

	// add department
	public String addDepartment(DepartmentModel dm) {
		try {
			DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con
					.prepareStatement("INSERT INTO departments(department_name, location) VALUES (?, ?)");
			ps.setString(1, dm.getDepartment_name());
			ps.setString(2, dm.getLocation());
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return status;

	}

	// all departments
	public List<DepartmentModel> getAllDepartments() {
		List<DepartmentModel> list = new ArrayList<>();
		try {
			DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement("select * from departments");
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				DepartmentModel dm = new DepartmentModel();
				dm.setDepartment_id(rs.getInt("department_id"));
				dm.setDepartment_name(rs.getString("department_name"));
				dm.setLocation(rs.getString("location"));

				list.add(dm);
			}

		} catch (Exception e) {
			System.out.println(e);
		}
		return list;
	}

	public DepartmentModel getById(int department_id) {
		DepartmentModel dm = new DepartmentModel();
		try {
			DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM departments WHERE department_id=?");
			ps.setInt(1, department_id);
			ResultSet rs = ps.executeQuery();
			while (rs.next()) {
				dm.setDepartment_id(rs.getInt("department_id"));
				dm.setDepartment_name(rs.getString("department_name"));
				dm.setLocation(rs.getString("location"));

			}

		} catch (Exception e) {
			System.out.println(e);
		}
		return dm;

	}

	// update department
	public String update(DepartmentModel dm) {
		try {
			DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con
					.prepareStatement("update departments set department_name=?,location=? where department_id=?");
			ps.setString(1, dm.getDepartment_name());
			ps.setString(2, dm.getLocation());
			ps.setInt(3, dm.getDepartment_id());
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			System.out.println(e);
		}
		return status;

	}

	// delete
	public String delete(int department_id) {
		try {
			DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement("delete from departments where department_id=?");
			ps.setInt(1, department_id);
			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}

		} catch (Exception e) {
			System.out.println(e);
		}
		return status;

	}
}
