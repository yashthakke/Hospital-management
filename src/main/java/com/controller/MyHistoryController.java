package com.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.entity.AppointmentEntity;
import com.entity.DoctorEntity;
import com.entity.MedicineEntity;
import com.entity.PatientDetailseEntity;
import com.entity.TestEntity;
import com.fasterxml.jackson.core.type.TypeReference;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.repositary.AppointmentRepositary;
import com.repositary.DoctorRepository;
import com.repositary.MedicineRepositary;
import com.repositary.PatientRepository;
import com.repositary.TestRepositary;


import jakarta.servlet.http.HttpSession;
@Controller
public class MyHistoryController {
	@Autowired 
	AppointmentRepositary appRepo;
	
	@Autowired
	TestRepositary testRepo;
	@Autowired
	PatientRepository patientRepo;
	@Autowired
	DoctorRepository docRepo;

	
	@Autowired
	MedicineRepositary medRepo;
	
	@GetMapping("myappointment")
	public String myapp(HttpSession session , Model model) {
		Integer patientId = (Integer) session.getAttribute("patientID");
	    if (patientId == null) {
	        model.addAttribute("error", "Session expired! Please login again.");
	        return "Login";
	    }
	        Optional<PatientDetailseEntity> patientOpt = patientRepo.findById(patientId);
	        if (patientOpt.isEmpty()) {
	            return "redirect:/error";
	        }

	        PatientDetailseEntity patient = patientOpt.get();
	        List<AppointmentEntity> appointments = appRepo.findByPatient(patient);

	        model.addAttribute("appointments", appointments);
	        return "MyHistory";
	
	}
	
	@GetMapping("viewallmyDetails")
	public String viewAppointmentDetails( Long appointmentId,
	                                     Model model, 
	                                     HttpSession session) {

	    // Ensure patient is logged in (optional)
		Integer patientId = (Integer) session.getAttribute("patientID");

	    if (patientId == null) {
	        return "redirect:/login";
	    }

	    // Find Appointment
	    Optional<AppointmentEntity> appointmentOpt = appRepo.findById(appointmentId);
	    if (appointmentOpt.isEmpty()) {
	        return "redirect:/error";
	    }

	    AppointmentEntity appointment = appointmentOpt.get();

	    // --- Parse Medicine JSON (List<Map>) ---
	    List<Map<String, Object>> medicineQuantities = new ArrayList();

	    try {
	        if (appointment.getMedicineQuantitiesJson() != null &&
	            !appointment.getMedicineQuantitiesJson().isEmpty()) {

	            ObjectMapper mapper = new ObjectMapper();

	            medicineQuantities = mapper.readValue(
	                    appointment.getMedicineQuantitiesJson(),
	                    new TypeReference<List<Map<String, Object>>>() {}
	            );
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    // --- Load all test names (optional) ---
	    List<TestEntity> testList = testRepo.findAll();
	    List<DoctorEntity> doctor = docRepo.findAll();
 
	    // --- Load all medicine master data ---
	    List<MedicineEntity> allMedicines = medRepo.findAll();

	    // Add data to Model
	    model.addAttribute("appointment", appointment);
	    model.addAttribute("tests", testList);
	    model.addAttribute("doctor",doctor);
	    model.addAttribute("medicines", allMedicines);
	    model.addAttribute("medicineQuantities", medicineQuantities);

	    // Return JSP for patient details
	    return "PatientAppointmentDetails";
	}


}
