/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.oceanview.service;

import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class BillService {

    public double calculateBill(String roomType,
                                LocalDate checkin,
                                LocalDate checkout){

        long nights = ChronoUnit.DAYS.between(checkin, checkout);

        double rate = 0;

        switch(roomType){
            case "Standard": rate = 8000; break;
            case "Deluxe": rate = 12000; break;
            case "Suite": rate = 18000; break;
        }

        return nights * rate;
    }
}
