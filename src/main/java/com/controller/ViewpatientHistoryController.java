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
import com.entity.MedicineEntity;
import com.entity.TestEntity;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.repositary.AppointmentRepositary;
import com.repositary.MedicineRepositary;
import com.repositary.PatientRepository;
import com.repositary.TestRepositary;
import com.fasterxml.jackson.core.type.TypeReference;

import jakarta.servlet.http.HttpSession;

@Controller

public class ViewpatientHistoryController {

    private final PatientRepository patientRepository;
	@Autowired
	AppointmentRepositary appRepo;
	
	@Autowired
	TestRepositary testRepo;

	
	@Autowired

	MedicineRepositary medRepo;

    ViewpatientHistoryController(PatientRepository patientRepository) {
        this.patientRepository = patientRepository;
    }
	
	@GetMapping("viewpatient")
	public String views(HttpSession session,Model model) {
		Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");

	    if (doctorId == null) {
	        return "redirect:/login";
	    }
	    List<AppointmentEntity> appoent =appRepo.findByDoctorDoctorId(doctorId);
	    model.addAttribute("appointments", appoent);
	    model.addAttribute("doctor", doctorId);
	    
	    
		return "ViewHistory";
		
	}
//	@GetMapping("viewAppointmentdetails")
//	public String detailspatient(HttpSession session, Model model, Long appointmentId) {
//	    Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
//	    if (doctorId == null) {
//	        return "redirect:/login";
//	    }
//
//	    Optional<AppointmentEntity> appointmentOpt = appRepo.findById(appointmentId);
//	    if (appointmentOpt.isEmpty()) {
//	        return "redirect:/error"; // or a proper error page
//	    }
//	    AppointmentEntity appointment = appointmentOpt.get();
//	  
//
//
//	    List<TestEntity> detailTest = testRepo.findAll();
//	    List<MedicineEntity> meddetail = medRepo.findAll();
//
//	    model.addAttribute("appointment", appointment);
//	    model.addAttribute("tests", detailTest);
//	    model.addAttribute("medicines", meddetail);
//
//	    return "ViewFullHistory";
//	}
	
	@GetMapping("viewAppointmentdetails")
	public String detailspatient(HttpSession session, Model model, Long appointmentId) {
	    Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
	    if (doctorId == null) {
	        return "redirect:/login";
	    }

	    Optional<AppointmentEntity> appointmentOpt = appRepo.findById(appointmentId);
	    if (appointmentOpt.isEmpty()) {
	        return "redirect:/error"; // or a proper error page
	    }
	    AppointmentEntity appointment = appointmentOpt.get();

	    List<TestEntity> detailTest = testRepo.findAll();
	    List<MedicineEntity> meddetail = medRepo.findAll();

	    // Parse medicineQuantitiesJson
	    List<Map<String, Object>> medicineQuantities = new ArrayList();
	    try {
	        if (appointment.getMedicineQuantitiesJson() != null) {
	            ObjectMapper mapper = new ObjectMapper();
	            medicineQuantities = mapper.readValue(
	                    appointment.getMedicineQuantitiesJson(),
	                    new TypeReference<List<Map<String, Object>>>() {}
	            );
	        }
	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    // Add attributes to model
	    model.addAttribute("appointment", appointment);
	    model.addAttribute("tests", detailTest);
	    model.addAttribute("medicines", meddetail);
	    model.addAttribute("medicineQuantities", medicineQuantities); // for JSP

	    return "ViewFullHistory";
	}

}
