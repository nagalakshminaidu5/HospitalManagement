package com.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.PatientsModel;
import com.utility.DB.DBConnection;

public class PatientDAO {
	
	Connection con=null;
	String status="fail";
	public String registerPatient(PatientsModel p) {
		try {
			DBConnection dbc=new DBConnection();
			con=dbc.getConnection();
			PreparedStatement ps=con.prepareStatement("INSERT INTO patients(username,password,first_name,last_name,age,gender,contact_number,address,email,medical_history) VALUES(?,?,?,?,?,?,?,?,?,?)");
			ps.setString(1,p.getUsername());
			ps.setString(2,p.getPassword());
			ps.setString(3,p.getFirst_name());
			ps.setString(4,p.getLast_name());
			ps.setInt(5, p.getAge());
			ps.setString(6, p.getGender());
			ps.setString(7, p.getContact_number());
			ps.setString(8, p.getAddress());
			ps.setString(9, p.getEmail());
			ps.setString(10, p.getMedical_history());
			int n=ps.executeUpdate();
			if(n>0) {
				status="success";
			}
		}catch(Exception e) {
			System.out.println(e);
		}
		
		return status;
		
	}
    public String patientLogin(PatientsModel p) {
        try {
            DBConnection dbc = new DBConnection();
            con = dbc.getConnection();

            PreparedStatement ps = con.prepareStatement(
                "select * from patients where username=? and password=?");

            ps.setString(1, p.getUsername());
            ps.setString(2, p.getPassword());

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                status = "success";
                p.setPatient_id(rs.getInt("patient_id"));
            }

        } catch (Exception e) {
            System.out.println(e);
        }
        return status;
    }
    
    
    
//    public List<PatientModel> getAllPatients() {
//        List<PatientModel> patients = new ArrayList<>();
//        String sql = "SELECT * FROM patients";
//
//        try (Connection con = new DBConnection().getConnection();
//             PreparedStatement ps = con.prepareStatement(sql);
//             ResultSet rs = ps.executeQuery()) {
//
//            while (rs.next()) {
//                PatientModel p = new PatientModel();
//                p.setPatient_id(rs.getInt("patient_id"));
//                p.setUsername(rs.getString("username"));
//                p.setFirst_name(rs.getString("first_name"));
//                p.setLast_name(rs.getString("last_name"));
//                p.setAge(rs.getInt("age"));
//                p.setGender(rs.getString("gender"));
//                p.setContact_number(rs.getString("contact_number"));
//                p.setAddress(rs.getString("address"));
//                p.setEmail(rs.getString("email"));
//                p.setMedical_history(rs.getString("medical_history"));
//                //p.setRegistration_date(rs.getDate("registration_date"));
//
//                patients.add(p);
//            }
//
//        } catch (Exception e) {
//            e.printStackTrace();
//        }
//
//        return patients;
//    }
    public List<PatientsModel> getPatientsWithCompletedAppointments() {
        List<PatientsModel> list = new ArrayList<>();
        try {
            Connection con = new DBConnection().getConnection();

            String sql = "SELECT DISTINCT p.* " +
                         "FROM patients p " +
                         "JOIN appointments a ON p.patient_id = a.patient_id " +
                         "JOIN appointments ad ON a.appointment_id = ad.appointment_id " +
                         "WHERE ad.status = 'Completed'";
            

            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                PatientsModel p = new PatientsModel();
                p.setPatient_id(rs.getInt("patient_id"));
                p.setFirst_name(rs.getString("first_name"));
                p.setLast_name(rs.getString("last_name"));
                p.setAge(rs.getInt("age"));
                p.setGender(rs.getString("gender"));
                p.setContact_number(rs.getString("contact_number"));
                list.add(p);
            }

            rs.close();
            ps.close();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}
