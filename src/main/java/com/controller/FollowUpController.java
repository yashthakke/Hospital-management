package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.AppointmentEntity;
import com.entity.DoctorEntity;
import com.entity.FollowupEntity;
import com.entity.MedicineEntity;
import com.entity.TestEntity;
import com.repositary.AppointmentRepositary;
import com.repositary.DoctorRepository;
import com.repositary.DoctorScheduleRepository;
import com.repositary.FollowupRepositary;
import com.repositary.MedicineRepositary;
import com.repositary.TestRepositary;

import jakarta.servlet.http.HttpSession;

@Controller
public class FollowUpController {

    @Autowired
    DoctorScheduleRepository reposi;

    @Autowired
    DoctorRepository doctorRepo;

    @Autowired
    AppointmentRepositary appointmentRepo;

    @Autowired
    TestRepositary testRepo;

    @Autowired
    MedicineRepositary med;

    @Autowired
    FollowupRepositary follow;
    @Autowired
    FollowupRepositary followUpRepo;

    @GetMapping("followUpAppointment")
    public String follow(Model model, @RequestParam Long appointmentId) {

        AppointmentEntity app = appointmentRepo.findById(appointmentId).orElse(null);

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
        return "UpcomingNew";
    }

    @PostMapping("/saveFollowUp")
    public String saveFollowUp(FollowupEntity followUp, 
                               @RequestParam("appointmentId") Long appointmentId) {

        AppointmentEntity app = appointmentRepo.findById(appointmentId)
                .orElseThrow(() -> new RuntimeException("Appointment not found"));
        

        // Associate appointment with follow-up
        followUp.setAppointment(app);
        followUp.setDoctor(app.getDoctor());
        followUp.setPatient(app.getPatient());

        // Save follow-up directly
        followUpRepo.save(followUp);
        
        return "redirect:/Doctorhome";  // Redirect to doctor's home
    }
    
    @GetMapping("upcomingFollowup")
    public String viewfollows(HttpSession session, Model model) {

        Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");

        if (doctorId == null) {
            return "redirect:/login"; 
        }

        DoctorEntity doctor = doctorRepo.findById(doctorId).orElse(null);
        if (doctor == null) {
            return "redirect:/login";  // session doctor not valid
        }

        // Only follow-ups for this logged-in doctor
        List<FollowupEntity> follow =followUpRepo.findByDoctorDoctorIdAndStatus(doctorId, "Scheduled");

        model.addAttribute("followups", follow);
        model.addAttribute("doctor", doctor);

		return "DoctorFollow";
    }
    
    @GetMapping("myfollowup")
    public String follws(HttpSession session , Model model) {
    	Integer patientId = (Integer) session.getAttribute("patientID");
	    if (patientId == null) {
	        model.addAttribute("error", "Session expired! Please login again.");
	        return "Login";
	    }
	    List<FollowupEntity> followlist =  follow.findByPatient_PatientId(patientId);
	    System.out.println(patientId);
	  
	    model.addAttribute("follows",followlist);

    	return "myFollow";
    }
    
    @GetMapping("followUpAppointments")
    public String follownew(Model model, @RequestParam("followupId") Long id) {
        FollowupEntity app = follow.findById(id).orElse(null);

        if (app == null) {
            return "appointmentNotFound";
        }

        List<TestEntity> testList = testRepo.findAll();
        model.addAttribute("tests", testList);

        List<MedicineEntity> medicineList = med.findAll();
        model.addAttribute("medicines", medicineList);

        model.addAttribute("appointment", app);
        return "UpcomingNewfollows";
    }



}
