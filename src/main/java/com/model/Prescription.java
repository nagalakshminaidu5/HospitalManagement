package com.model;

import java.io.Serializable;

public class Prescription implements Serializable {
	private static final long serialVersionUID = 1L;
	private int prescriptionId;
    private int appointmentId;
    private int patientId;
    private int medicineId;
    private String medicineName;
    private String prescribedTablets;
    private int detail_id;
    private int appointment_id;
    private String prescribed_tablets;
    private int medicine_id; 
    private int quantity_given;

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
	public String getPrescribed_tablets() {
		return prescribed_tablets;
	}
	public void setPrescribed_tablets(String prescribed_tablets) {
		this.prescribed_tablets = prescribed_tablets;
	}
	public int getMedicine_id() {
		return medicine_id;
	}
	public void setMedicine_id(int medicine_id) {
		this.medicine_id = medicine_id;
	}
	public int getQuantity_given() {
		return quantity_given;
	}
	public void setQuantity_given(int quantity_given) {
		this.quantity_given = quantity_given;
	}
	public static long getSerialversionuid() {
		return serialVersionUID;
	}
	// Getters and Setters
    public int getPrescriptionId() { return prescriptionId; }
    public void setPrescriptionId(int prescriptionId) { this.prescriptionId = prescriptionId; }

    public int getAppointmentId() { return appointmentId; }
    public void setAppointmentId(int appointmentId) { this.appointmentId = appointmentId; }

    public int getPatientId() { return patientId; }
    public void setPatientId(int patientId) { this.patientId = patientId; }

    public int getMedicineId() { return medicineId; }
    public void setMedicineId(int medicineId) { this.medicineId = medicineId; }

    public String getMedicineName() { return medicineName; }
    public void setMedicineName(String medicineName) { this.medicineName = medicineName; }

    public String getPrescribedTablets() { return prescribedTablets; }
    public void setPrescribedTablets(String prescribedTablets) { this.prescribedTablets = prescribedTablets; }
}




