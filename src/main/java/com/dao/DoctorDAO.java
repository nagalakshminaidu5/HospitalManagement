package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.DoctorModel;
import com.model.Doctor_ScheduleModel;
import java.sql.Statement;
import com.utility.DB.DBConnection;

public class DoctorDAO {
	Connection con = null;
	String status = "fail";

	public String addDoctor(DoctorModel d, int departmentId) {

	    String status = "fail";

	    String insertDoctor = "INSERT INTO doctors(username, password, first_name, last_name, specialty, qualification, experience, gender, contact_number, email) VALUES(?,?,?,?,?,?,?,?,?,?)";

	    String insertDept = "INSERT INTO doctor_department(doctor_id, department_id) VALUES(?,?)";

	    try (Connection con = new DBConnection().getConnection()) {

	        con.setAutoCommit(false);

	        try (PreparedStatement psDoctor =
	                     con.prepareStatement(insertDoctor, Statement.RETURN_GENERATED_KEYS)) {

	            psDoctor.setString(1, d.getUsername());
	            psDoctor.setString(2, d.getPassword());
	            psDoctor.setString(3, d.getFirst_name());
	            psDoctor.setString(4, d.getLast_name());
	            psDoctor.setString(5, d.getSpecialty());
	            psDoctor.setString(6, d.getQualification());
	            psDoctor.setInt(7, d.getExperience());
	            psDoctor.setString(8, d.getGender());
	            psDoctor.setString(9, d.getContact_number());
	            psDoctor.setString(10, d.getEmail());

	            int n = psDoctor.executeUpdate();

	            if (n == 0) {
	                throw new Exception("Doctor insert failed");
	            }

	            try (ResultSet rs = psDoctor.getGeneratedKeys()) {

	                if (rs.next()) {

	                    int doctorId = rs.getInt(1);

	                    try (PreparedStatement psDept =
	                                 con.prepareStatement(insertDept)) {

	                        psDept.setInt(1, doctorId);
	                        psDept.setInt(2, departmentId);

	                        int m = psDept.executeUpdate();

	                        if (m == 0) {
	                            throw new Exception("Department mapping failed");
	                        }
	                    }
	                } else {
	                    throw new Exception("No doctor ID generated");
	                }
	            }

	            // ✅ If everything successful → commit
	            con.commit();
	            status = "success";

	        } catch (Exception e) {

	            // ❌ If anything fails → rollback
	            con.rollback();
	            e.printStackTrace();
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}
	public String addDoctotSchedule(Doctor_ScheduleModel ds) {
		try {
			DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement(
					"INSERT INTO doctor_schedule(doctor_id,day_of_week,start_time,end_time) VALUES(?,?,?,?)");
			ps.setInt(1, ds.getDoctor_id());
			ps.setString(2, ds.getDay_of_week());
			ps.setString(3, ds.getStart_time());
			ps.setString(4, ds.getEnd_time());

			int n = ps.executeUpdate();
			if (n > 0) {
				status = "success";
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;

	}

	public List<DoctorModel> getDoctorsByDepartment(int departmentId) {
	    List<DoctorModel> list = new ArrayList<>();

	    try {
	    	DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement( "SELECT d.* FROM doctors d " +
	                     "JOIN doctor_department dd ON d.doctor_id = dd.doctor_id " +
	                     "WHERE dd.department_id = ?");
	        ps.setInt(1, departmentId);

	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            DoctorModel d = new DoctorModel();
	            d.setDoctor_id(rs.getInt("doctor_id"));
	            d.setUsername(rs.getString("username"));
	            d.setFirst_name(rs.getString("first_name"));
	            d.setLast_name(rs.getString("last_name"));
	            d.setSpecialty(rs.getString("specialty"));
	            d.setQualification(rs.getString("qualification"));
	            d.setExperience(rs.getInt("experience"));
	            d.setGender(rs.getString("gender"));
	            d.setContact_number(rs.getString("contact_number"));
	            d.setEmail(rs.getString("email"));
	            list.add(d);
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return list;
	}
	public DoctorModel getDoctorById(int doctor_id) {
		DoctorModel d=new DoctorModel();
	    try {
	    	DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement("SELECT * FROM doctors WHERE doctor_id = ?");
	        ps.setInt(1, doctor_id);

	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            d = new DoctorModel();
	            d.setDoctor_id(rs.getInt("doctor_id"));
	            d.setUsername(rs.getString("username"));
	            d.setPassword(rs.getString("password"));
	            d.setFirst_name(rs.getString("first_name"));
	            d.setLast_name(rs.getString("last_name"));
	            d.setSpecialty(rs.getString("specialty"));
	            d.setQualification(rs.getString("qualification"));
	            d.setExperience(rs.getInt("experience"));
	            d.setGender(rs.getString("gender"));
	            d.setContact_number(rs.getString("contact_number"));
	            d.setEmail(rs.getString("email"));
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
		return d;
		
	}
	
	
	
	public String updateDoctor(DoctorModel d) {
	    try {
	    	DBConnection dbc = new DBConnection();
			con = dbc.getConnection();
			PreparedStatement ps = con.prepareStatement( "UPDATE doctors SET username=?, password=?, first_name=?, last_name=?, " +
	                     "specialty=?, qualification=?, experience=?, gender=?, contact_number=?, email=? " +
	                     "WHERE doctor_id=?");

	        ps.setString(1, d.getUsername());
	        ps.setString(2, d.getPassword());
	        ps.setString(3, d.getFirst_name());
	        ps.setString(4, d.getLast_name());
	        ps.setString(5, d.getSpecialty());
	        ps.setString(6, d.getQualification());
	        ps.setInt(7, d.getExperience());
	        ps.setString(8, d.getGender());
	        ps.setString(9, d.getContact_number());
	        ps.setString(10, d.getEmail());
	        ps.setInt(11, d.getDoctor_id());

	       int n= ps.executeUpdate();
	        if (n > 0) {
				status = "success";
			}

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return status;
	}
	public String deleteDoctor(int doctorId) {
        try {
            DBConnection dbc = new DBConnection();
            con = dbc.getConnection();

            // 1️⃣ Delete mapping first (IMPORTANT)
            PreparedStatement ps1 = con.prepareStatement(
                "DELETE FROM doctor_department WHERE doctor_id=?"
            );
            ps1.setInt(1, doctorId);
            ps1.executeUpdate();

            // 2️⃣ Delete doctor
            PreparedStatement ps2 = con.prepareStatement(
                "DELETE FROM doctors WHERE doctor_id=?"
            );
            ps2.setInt(1, doctorId);

            int n = ps2.executeUpdate();
            if (n > 0) {
                status = "success";
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
	public int getDepartmentIdByDoctor(int doctorId) {
	    int deptId = 0;
	    try {
	        Connection con = new DBConnection().getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "SELECT department_id FROM doctor_department WHERE doctor_id=?"
	        );
	        ps.setInt(1, doctorId);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            deptId = rs.getInt("department_id");
	        }
	        rs.close();
	        ps.close();
	        con.close();
	    } catch(Exception e) {
	        System.out.println(e);
	    }
	    return deptId;
	}
	public DoctorModel loginDoctor(String username, String password) {
        DoctorModel doctor = null;
        try (Connection con = new DBConnection().getConnection()) {
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM doctors WHERE username=? AND password=?"
            );
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                doctor = new DoctorModel();
                doctor.setDoctor_id(rs.getInt("doctor_id"));
                doctor.setUsername(rs.getString("username"));
                doctor.setFirst_name(rs.getString("first_name"));
                doctor.setLast_name(rs.getString("last_name"));
                doctor.setSpecialty(rs.getString("specialty"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return doctor;
    }
	 public List<DoctorModel> getAllDoctors() {
	        List<DoctorModel> list = new ArrayList<>();
	        try (Connection con = new DBConnection().getConnection()) {
	            PreparedStatement ps = con.prepareStatement("SELECT * FROM doctors");
	            ResultSet rs = ps.executeQuery();
	            while (rs.next()) {
	                DoctorModel d = new DoctorModel();
	                d.setDoctor_id(rs.getInt("doctor_id"));
	                d.setUsername(rs.getString("username"));
	                d.setPassword(rs.getString("password"));
	                d.setFirst_name(rs.getString("first_name"));
	                d.setLast_name(rs.getString("last_name"));
	                d.setSpecialty(rs.getString("specialty"));
	                d.setQualification(rs.getString("qualification"));
	                d.setExperience(rs.getInt("experience"));
	                d.setGender(rs.getString("gender"));
	                d.setContact_number(rs.getString("contact_number"));
	                d.setEmail(rs.getString("email"));
	                //d.setDepartment_id(rs.getInt("department_id")); // if you have this column

	                list.add(d);
	            }

	        } catch (Exception e) {
	            e.printStackTrace();
	        }
	        return list;
	 }
}
