package com.controller;

import java.util.Comparator;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.AppointmentEntity;
import com.entity.DoctorEntity;
import com.entity.MedicineEntity;
import com.entity.ScheduleEntity;
import com.entity.TestEntity;
import com.repositary.AppointmentRepositary;
import com.repositary.DoctorRepository;
import com.repositary.DoctorScheduleRepository;
import com.repositary.MedicineRepositary;
import com.repositary.TestRepositary;

import jakarta.servlet.http.HttpSession;

@Controller
public class DoctorController {
	@Autowired
	DoctorScheduleRepository reposi;
	@Autowired
	DoctorRepository doctorRepo;
	
	@Autowired 
	AppointmentRepositary appointment;
	@Autowired
	TestRepositary testRepo;
	
	@Autowired
	MedicineRepositary med;
	

	@GetMapping("Doctorhome")
	public String homes() {
		return "DoctorHome";
	}
	
	@GetMapping("/")
	public String Wel() {
		return "PatientWelcome";
	}
	

	@GetMapping("Scedules")
	public String Schedule() {
		return "DoctorSchedule";
	}
	@PostMapping("/saveSchedule")
	public String saveSchedule(HttpSession session,
	                           @ModelAttribute ScheduleEntity schedule) {

	    Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
	    DoctorEntity doctor = doctorRepo.findById(doctorId)
	                                    .orElseThrow(() -> new RuntimeException("Doctor not found"));

	    schedule.setDoctor(doctor);
	    reposi.save(schedule);

	    return "redirect:/Doctorhome";
	}
//	 @GetMapping("/doctorSchedule")
//	    public String viewSchedule(HttpSession session, Model model) {
//		 // Get logged-in doctor ID
//	        Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
//
//	        if (doctorId == null) {
//	            return "redirect:/login";
//	        }
//
//	        List<ScheduleEntity> schedules = reposi.findAll();
//		     model.addAttribute("schedules", schedules);
//
//	        return "ViewSchedule"; 
//	    }
	@GetMapping("/doctorSchedule")
	public String viewSchedule(HttpSession session, Model model) {
	    Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");

	    if (doctorId == null) {
	        return "redirect:/login";
	    }

	    // Correct repository method
	    List<ScheduleEntity> schedules = reposi.findByDoctor_DoctorId(doctorId);

	  

	    model.addAttribute("schedules", schedules);
	    return "ViewSchedule";
	}

	@GetMapping("doctorAppointment")
	public String views(HttpSession session,Model model) {
		Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");

	    if (doctorId == null) {
	        return "redirect:/login";
	    }
	  
	    
	     
	    List<AppointmentEntity> appointments = appointment.findByDoctor_DoctorId(doctorId);
	    System.out.println("Doctor ID: " + doctorId);
	    System.out.println("Appointments count: " + appointments.size());

	    model.addAttribute("appointment",appointments);
		return "ViewpatientAppointment";
	}
	
	@GetMapping("/editAppointment")
	public String editAppointment(
	        @RequestParam Long appointmentId,
	        Model model) {

	    AppointmentEntity app = appointment.findById(appointmentId).orElse(null);

	    if (app == null) {
	        return "appointmentNotFound";
	    }

	    // Fetch all test list
	    List<TestEntity> testList = testRepo.findAll();
	    model.addAttribute("tests", testList);

	    // Fetch all medicines
	    List<MedicineEntity> medicineList = med.findAll();
	    model.addAttribute("medicines", medicineList);

	    model.addAttribute("appointment", app);

	    return "editappointmentDetails";
	}


	
}
