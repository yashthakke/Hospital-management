package com.controller;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.AppointmentEntity;
import com.entity.AppointmentCostEntity;
import com.entity.LabRequestEntity;
import com.entity.MedicineEntity;
import com.entity.TestEntity;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.repositary.AppointmentRepositary;
import com.repositary.AppointmentCostRepository;
import com.repositary.LabRepositary;
import com.repositary.MedicineRepositary;
import com.repositary.TestRepositary;

@Controller
public class UpdateController {
	@Autowired
	MedicineRepositary medicineRepo;

    @Autowired
    private AppointmentRepositary appointmentRepo;

    @Autowired
    private LabRepositary labRequestRepo;

    @Autowired
    private AppointmentCostRepository appointmentCostRepo;

    @Autowired
    private TestRepositary testRepo;

    @PostMapping("/updateAppointment")
    public String updateAppointment(
            @RequestParam Long appointmentId,
            @RequestParam String diagnosisNotes,
            @RequestParam(required = false) String selectedTestIds,
            @RequestParam(required = false) String selectedMedicinesData,
            @RequestParam String status,
            @RequestParam String requestDate,
            @RequestParam String requestTime,
            @RequestParam(required = false) Boolean emergency
    ) {

        AppointmentEntity appointment = appointmentRepo.findById(appointmentId).orElse(null);
        if (appointment == null) {
            System.out.println("Error: Appointment not found");
            return "redirect:/appointments";
        }

        // ------------ Update Basic Fields ------------
        appointment.setDiagnosisNotes(diagnosisNotes);
        appointment.setStatus(status);
        appointment.setEmergency(emergency != null && emergency);
        appointment.setRequestDate(LocalDate.parse(requestDate));
        appointment.setRequestTime(LocalTime.parse(requestTime));

        // ------------ Medicines ------------
        if (selectedMedicinesData != null && !selectedMedicinesData.trim().isEmpty()) {
            appointment.setMedicineQuantitiesJson(selectedMedicinesData);
        } else {
            appointment.setMedicineQuantitiesJson(null);
        }

        // ------------ Tests & Lab Request ------------
        if (selectedTestIds != null && !selectedTestIds.trim().isEmpty()) {

            appointment.setSelectedTestIds(selectedTestIds);

            LabRequestEntity labReq = appointment.getLabRequest();
            if (labReq == null) {
                labReq = new LabRequestEntity();
            }

            labReq.setTestIds(selectedTestIds);
            labReq.setDoctor(appointment.getDoctor());
            labReq.setPatient(appointment.getPatient());
            labReq.setAppointment(appointment);

            labReq = labRequestRepo.save(labReq);
            appointment.setLabRequest(labReq);

        } else {

            appointment.setSelectedTestIds(null);

            if (appointment.getLabRequest() != null) {
                labRequestRepo.delete(appointment.getLabRequest());
                appointment.setLabRequest(null);
            }
        }

        appointmentRepo.save(appointment);
        
        if (selectedMedicinesData != null && !selectedMedicinesData.trim().isEmpty()) {
            appointment.setMedicineQuantitiesJson(selectedMedicinesData);

            // ---------------- Deduct stock ----------------
            try {
                ObjectMapper mapper = new ObjectMapper();
                List<Map<String, Object>> meds = Arrays.asList(mapper.readValue(selectedMedicinesData, Map[].class));
                for (Map<String, Object> m : meds) {
                    Long medId = Long.valueOf(m.get("id").toString());
                    Integer qty = Integer.valueOf(m.get("qty").toString());
                    MedicineEntity medEntity = medicineRepo.findById(medId).orElse(null);
                    if (medEntity != null) {
                        medEntity.setStockQuantity(Math.max(0, medEntity.getStockQuantity() - qty));
                        medicineRepo.save(medEntity);
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
            }
        } else {
            appointment.setMedicineQuantitiesJson(null);
        }


        // ------------ Calculate Total Fee ------------
        double totalFee = 0;

        // Doctor fee
        if (appointment.getDoctor() != null) {
            totalFee += appointment.getDoctor().getConsultationFee();
        }

        // Medicines fee
        if (selectedMedicinesData != null && !selectedMedicinesData.trim().isEmpty()) {
            totalFee += Arrays.stream(selectedMedicinesData.replace("[", "").replace("]", "").split("},"))
                    .mapToDouble(s -> {
                        String priceStr = s.replaceAll(".*\"price\":([0-9.]+).*", "$1");
                        String qtyStr = s.replaceAll(".*\"qty\":([0-9]+).*", "$1");
                        return Double.parseDouble(priceStr) * Integer.parseInt(qtyStr);
                    }).sum();
        }

        // ------------ Add Test Fees ------------
        if (selectedTestIds != null && !selectedTestIds.trim().isEmpty()) {
            String[] testIdArray = selectedTestIds.split(",");
            for (String idStr : testIdArray) {
                try {
                    Long testId = Long.parseLong(idStr.trim());
                    TestEntity test = testRepo.findById(testId).orElse(null);
                    if (test != null && test.getCost() != null) {
                        totalFee += test.getCost();
                    }
                } catch (NumberFormatException e) {
                    System.out.println("Invalid test ID: " + idStr);
                }
            }
        }

        // ------------ Save Appointment Cost ------------
        AppointmentCostEntity cost = appointmentCostRepo.findByAppointmentAppointmentId(appointmentId);
        if (cost == null) {
            cost = new AppointmentCostEntity();
            cost.setAppointment(appointment);
        }
        cost.setTotalFee(totalFee);
        cost.setPaymentStatus("Pending"); 
        appointmentCostRepo.save(cost);

        return "redirect:/viewAppointment?appointmentId=" + appointmentId;
    }
}
