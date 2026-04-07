package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.model.Medicine;
import com.model.PharmacyStaff;
import com.model.Prescription;
import com.utility.DB.DBConnection;

public class PharmacyDAO {
	 /* 🔐 Login */
    public PharmacyStaff login(String username, String password) {
        PharmacyStaff staff = null;
        try (Connection con = new DBConnection().getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM pharmacy_staff WHERE username=? AND password=?"
            );
            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                staff = new PharmacyStaff();
                staff.setStaff_id(rs.getInt("staff_id"));
                staff.setName(rs.getString("name"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staff;
    }

    /* 📋 View completed prescriptions */
    public ResultSet getCompletedPrescriptions() {
        try {
            Connection con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT a.appointment_id, p.first_name, p.last_name, ad.prescribed_tablets " +
                "FROM appointment_details ad " +
                "JOIN appointments a ON ad.appointment_id=a.appointment_id " +
                "JOIN patients p ON a.patient_id=p.patient_id " +
                "WHERE ad.status='Completed'"
            );
            return ps.executeQuery();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /* ➕ Add medicine */
    public boolean addMedicine(Medicine m) {
        try (Connection con = new DBConnection().getConnection()) {

            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO medicines(medicine_name, stock, price, expiry_date) VALUES(?,?,?,?)"
            );
            ps.setString(1, m.getMedicine_name());
            ps.setInt(2, m.getStock());
            ps.setDouble(3, m.getPrice());
            ps.setDate(4, m.getExpiry_date());

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    /* 📋 View medicines */
    public ResultSet getAllMedicines() {
        try {
            Connection con = new DBConnection().getConnection();
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM medicines"
            );
            return ps.executeQuery();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

    /* ✏ Update stock */
    public boolean updateMedicine(Medicine med){
        try(Connection con = new DBConnection().getConnection()){
            String sql = "UPDATE medicines SET medicine_name=?, stock=?, price=?, expiry_date=? WHERE medicine_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, med.getMedicine_name());
            ps.setInt(2, med.getStock());
            ps.setDouble(3, med.getPrice());
            ps.setDate(4, med.getExpiry_date());
            ps.setInt(5, med.getMedicine_id());
            int n = ps.executeUpdate();
            return n > 0;
        } catch(Exception e){
            e.printStackTrace();
        }
        return false;
    }
    public Medicine getMedicineById(int id){
        Medicine med = null;
        try(Connection con = new DBConnection().getConnection()){
            String sql = "SELECT * FROM medicines WHERE medicine_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                med = new Medicine();
                med.setMedicine_id(rs.getInt("medicine_id"));
                med.setMedicine_name(rs.getString("medicine_name"));
                med.setStock(rs.getInt("stock"));
                med.setPrice(rs.getDouble("price"));
                med.setExpiry_date(rs.getDate("expiry_date"));
            }
        } catch(Exception e){ e.printStackTrace(); }
        return med;
    }
    public boolean deleteMedicine(int id){
        try(Connection con = new DBConnection().getConnection()){
            String sql = "DELETE FROM medicines WHERE medicine_id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);
            int n = ps.executeUpdate();
            return n > 0;
        } catch(Exception e){
            e.printStackTrace();
        }
        return false;
    }
 // Decrease stock and record transaction
    public boolean giveMedicine(int medicineId, int patientId, int quantity) {
        try(Connection con = new DBConnection().getConnection()){
            // 1. Check stock
            String sqlCheck = "SELECT stock FROM medicines WHERE medicine_id=?";
            PreparedStatement psCheck = con.prepareStatement(sqlCheck);
            psCheck.setInt(1, medicineId);
            ResultSet rs = psCheck.executeQuery();
            if(rs.next()){
                int stock = rs.getInt("stock");
                if(stock < quantity){
                    return false; // Not enough stock
                }
            } else {
                return false; // Medicine not found
            }

            // 2. Update stock
            String sqlUpdate = "UPDATE medicines SET stock = stock - ? WHERE medicine_id=?";
            PreparedStatement psUpdate = con.prepareStatement(sqlUpdate);
            psUpdate.setInt(1, quantity);
            psUpdate.setInt(2, medicineId);
            psUpdate.executeUpdate();

            // 3. Insert log
            String sqlLog = "INSERT INTO medicine_stock_log(medicine_id, patient_id, quantity) VALUES(?,?,?)";
            PreparedStatement psLog = con.prepareStatement(sqlLog);
            psLog.setInt(1, medicineId);
            psLog.setInt(2, patientId);
            psLog.setInt(3, quantity);
            psLog.executeUpdate();

            return true;
        } catch(Exception e){
            e.printStackTrace();
        }
        return false;
    }
    public List<Prescription> getPrescriptionsByPatient(int patientId) {
        List<Prescription> list = new ArrayList<>();
        String sql = "SELECT ad.detail_id, ad.appointment_id, ad.problem_description, ad.prescribed_tablets, " +
                     "m.medicine_id, m.medicine_name " +
                     "FROM appointment_details ad " +
                     "JOIN medicines m ON m.medicine_name LIKE CONCAT('%', ad.prescribed_tablets, '%') " + 
                     "WHERE ad.appointment_id IN (SELECT appointment_id FROM appointments WHERE patient_id=?) " +
                     "AND ad.status='Completed'";

        try (Connection con = new DBConnection().getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, patientId);
            ResultSet rs = ps.executeQuery();

            while(rs.next()){
                Prescription p = new Prescription();
                p.setPrescriptionId(rs.getInt("detail_id"));
                p.setAppointmentId(rs.getInt("appointment_id"));
                p.setPatientId(patientId);
                p.setMedicineId(rs.getInt("medicine_id"));
                p.setMedicineName(rs.getString("medicine_name"));
                p.setPrescribedTablets(rs.getString("prescribed_tablets"));
                list.add(p);
            }

        } catch(Exception e){
            e.printStackTrace();
        }
        return list;
    }
    public List<PharmacyStaff> getAllStaff() {
        List<PharmacyStaff> list = new ArrayList<>();
        try {Connection con = new DBConnection().getConnection();
            String sql = "SELECT * FROM pharmacy_staff";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
            	PharmacyStaff s = new PharmacyStaff();
                s.setStaff_id(rs.getInt("staff_id"));
                s.setUsername(rs.getString("username"));
                s.setName(rs.getString("name"));
                s.setContact_number(rs.getString("contact_number"));
                s.setPassword(rs.getString("password")); // optional
                list.add(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
 // Get staff by ID
    public PharmacyStaff getStaffById(int staff_id) {
        PharmacyStaff s = null;
        String sql = "SELECT * FROM pharmacy_staff WHERE staff_id=?";
        try (Connection conn =new DBConnection().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staff_id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    s = new PharmacyStaff();
                    s.setStaff_id(rs.getInt("staff_id"));
                    s.setUsername(rs.getString("username"));
                    s.setPassword(rs.getString("password"));
                    s.setName(rs.getString("name"));
                    s.setContact_number(rs.getString("contact_number"));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return s;
    }
    // Add new staff
    public boolean addStaff(PharmacyStaff s) {
        String sql = "INSERT INTO pharmacy_staff(username,password,name,contact_number) VALUES(?,?,?,?)";
        try (Connection conn =new DBConnection().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, s.getUsername());
            ps.setString(2, s.getPassword());
            ps.setString(3, s.getName());
            ps.setString(4, s.getContact_number());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    public boolean updateStaff(PharmacyStaff s) {
        String sql = "UPDATE pharmacy_staff SET username=?, password=?, name=?, contact_number=? WHERE staff_id=?";
        try (Connection conn =new DBConnection().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, s.getUsername());
            ps.setString(2, s.getPassword());
            ps.setString(3, s.getName());
            ps.setString(4, s.getContact_number());
            ps.setInt(5, s.getStaff_id());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
 // Delete staff
    public boolean deleteStaff(int staff_id) {
        String sql = "DELETE FROM pharmacy_staff WHERE staff_id=?";
        try (Connection conn =new DBConnection().getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, staff_id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

}




