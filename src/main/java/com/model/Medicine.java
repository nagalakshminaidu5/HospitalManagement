package com.model;

import java.sql.Date;

public class Medicine {
	private int medicine_id;
    private String medicine_name;
    private int stock;
    private double price;
    private Date expiry_date;

    public int getMedicine_id() {
        return medicine_id;
    }
    public void setMedicine_id(int medicine_id) {
        this.medicine_id = medicine_id;
    }

    public String getMedicine_name() {
        return medicine_name;
    }
    public void setMedicine_name(String medicine_name) {
        this.medicine_name = medicine_name;
    }

    public int getStock() {
        return stock;
    }
    public void setStock(int stock) {
        this.stock = stock;
    }

    public double getPrice() {
        return price;
    }
    public void setPrice(double price) {
        this.price = price;
    }

    public Date getExpiry_date() {
        return expiry_date;
    }
    public void setExpiry_date(Date expiry_date) {
        this.expiry_date = expiry_date;
    }
}



