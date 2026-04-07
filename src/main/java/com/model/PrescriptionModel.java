package com.model;

import java.sql.Date;
import java.sql.Timestamp;

public class PrescriptionModel {
	private int appointmentId;
    private String doctorName;
    private String problemDescription;
    private String prescribedTablets;
    private Date updatedAt;

    public int getAppointmentId() {
        return appointmentId;
    }
    public void setAppointmentId(int appointmentId) {
        this.appointmentId = appointmentId;
    }

    public String getDoctorName() {
        return doctorName;
    }
    public void setDoctorName(String doctorName) {
        this.doctorName = doctorName;
    }

    public String getProblemDescription() {
        return problemDescription;
    }
    public void setProblemDescription(String problemDescription) {
        this.problemDescription = problemDescription;
    }

    public String getPrescribedTablets() {
        return prescribedTablets;
    }
    public void setPrescribedTablets(String prescribedTablets) {
        this.prescribedTablets = prescribedTablets;
    }

    public Date getUpdatedAt() {
        return updatedAt;
    }
	public void setUpdatedAt(Timestamp timestamp) {
		
		
	}
    
}



