package com.oceanview.model;

import java.sql.Date;

public class Reservation {

    private int reservationId;
    private String guestName;
    private String address;
    private String contactNumber;
    private String roomType;
    private Date checkinDate;
    private Date checkoutDate;
    private double totalBill;
    private String status;

    // Getters
    public int getReservationId() { return reservationId; }
    public String getGuestName() { return guestName; }
    public String getAddress() { return address; }
    public String getContactNumber() { return contactNumber; }
    public String getRoomType() { return roomType; }
    public Date getCheckinDate() { return checkinDate; }
    public Date getCheckoutDate() { return checkoutDate; }
    public double getTotalBill() { return totalBill; }
    public String getStatus() { return status; }

    // Setters
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }
    public void setGuestName(String guestName) { this.guestName = guestName; }
    public void setAddress(String address) { this.address = address; }
    public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }
    public void setRoomType(String roomType) { this.roomType = roomType; }
    public void setCheckinDate(Date checkinDate) { this.checkinDate = checkinDate; }
    public void setCheckoutDate(Date checkoutDate) { this.checkoutDate = checkoutDate; }
    public void setTotalBill(double totalBill) { this.totalBill = totalBill; }
    public void setStatus(String status) { this.status = status; }

    
}