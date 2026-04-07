package com.model;

import java.sql.Timestamp;

public class AppointmentDetailModel {

	
		private int detail_id;
	    private int appointment_id;
	    private String problem_description;
	    private String prescribed_tablets;
	    private String status;
	    // Extra fields for doctor view
	    private String appointment_date;
	    private String appointment_time;
	    private String patient_name;
	    
	    
	    
	    
		public String getAppointment_date() {
			return appointment_date;
		}
		public void setAppointment_date(String appointment_date) {
			this.appointment_date = appointment_date;
		}
		public String getAppointment_time() {
			return appointment_time;
		}
		public void setAppointment_time(String appointment_time) {
			this.appointment_time = appointment_time;
		}
		public String getPatient_name() {
			return patient_name;
		}
		public void setPatient_name(String patient_name) {
			this.patient_name = patient_name;
		}
		public int getDetail_id() {
			return detail_id;
		}
		public void setDetail_id(int detail_id) {
			this.detail_id = detail_id;
		}
		public int getAppointment_id() {
			return appointment_id;
		}
		public void setAppointment_id(int appointment_id) {
			this.appointment_id = appointment_id;
		}
		public String getProblem_description() {
			return problem_description;
		}
		public void setProblem_description(String problem_description) {
			this.problem_description = problem_description;
		}
		public String getPrescribed_tablets() {
			return prescribed_tablets;
		}
		public void setPrescribed_tablets(String prescribed_tablets) {
			this.prescribed_tablets = prescribed_tablets;
		}
		public String getStatus() {
			return status;
		}
		public void setStatus(String status) {
			this.status = status;
		}
	    
	}