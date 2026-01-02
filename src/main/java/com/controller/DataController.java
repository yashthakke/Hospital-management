package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.GetMapping;
import com.HospitalManagmentApplication;
import com.entity.*;
import com.repositary.*;

import jakarta.servlet.http.HttpSession;

@Controller
public class DataController {

    private final UpdateController updateController;

    private final HospitalManagmentApplication hospitalManagmentApplication;

    @Autowired
    private UserRepository userRepo;

    @Autowired
    private DoctorRepository doctorRepo;

    @Autowired
    private NurseRepositary nurseRepo;

    @Autowired
    private StaffDetailsRepository staffRepo;
    
    @Autowired
    private PatientRepository patientRepo;

    DataController(HospitalManagmentApplication hospitalManagmentApplication, UpdateController updateController) {
        this.hospitalManagmentApplication = hospitalManagmentApplication;
        this.updateController = updateController;
    }

    @GetMapping("/regis")
    public String register() {
        return "Register";
    }
    @GetMapping("/patienRegis")
    public String patients() {
        return "PatientRegister";
    }

    @PostMapping("/signup")
    public String signup(UserEntity user, 
                         DoctorEntity doctor, 
                         OtherStaffEntity nurse, 
                         StaffDetailsEntity staff,
                         Model model) {

       
        user.setStatus(UserEntity.Status.PENDING);  

        UserEntity savedUser = userRepo.save(user);
        String role = user.getRole().name();
        

        switch (user.getRole()) {

            case DOCTOR:
                doctor.setLoginUser(savedUser);
                doctorRepo.save(doctor);
                model.addAttribute("message", "Doctor registered! Waiting for admin approval.");
                model.addAttribute("role", user.getRole().name());
                break;

            case NURSE:
                nurse.setLoginUser(savedUser);
                nurseRepo.save(nurse);
                model.addAttribute("message", "Nurse registered! Waiting for admin approval.");
                model.addAttribute("role", user.getRole().name());
                break;

//            case STAFF:
//                staff.setLoginUser(savedUser);
//                staffRepo.save(staff);
//                model.addAttribute("message", "Staff registered! Waiting for admin approval.");
//                model.addAttribute("role", user.getRole().name());
//                break;
                
            case STAFF:
                staff.setLoginUser(savedUser);

                staff.setDepartment(null);

                // Save staff
                staffRepo.save(staff);

                // Add feedback
                model.addAttribute("message", "Staff registered! Waiting for admin approval.");
                model.addAttribute("role", user.getRole().name());
                break;


            default:
                model.addAttribute("error", "Invalid role selected.");
                return "Register";
        }
        model.addAttribute("role", role);
        model.addAttribute("redirectUrl", "/login");

        return "";
    }


    @PostMapping("/patientregister")
    public String patientRegister(UserEntity user, 
                                  PatientDetailseEntity ent,
                                  Model model) {

        // Patient = auto-approved
        user.setStatus(UserEntity.Status.APPROVED);
        user.setRole(UserEntity.Role.PATIENT); 

        UserEntity savedUser = userRepo.save(user);

        ent.setLoginUser(savedUser);
        patientRepo.save(ent);

        model.addAttribute("message", 
            "Patient registered successfully! You can now log in.");

        return "Login";
    }

    
    @GetMapping("/login")
    public String loginPage() {
        return "ManagmentLogin"; 
    }
    
    @PostMapping("/Stafflogin")
    public String login(String email, String password, Model model, HttpSession session) {
        UserEntity user = userRepo.findByEmailAndPassword(email, password);

        if (user == null) {
            model.addAttribute("error", "Invalid email or password");
            return "Login"; 
        }

       
        if (user.getRole() == UserEntity.Role.DOCTOR) {
            DoctorEntity doctor = doctorRepo.findByLoginUser(user);
            if (doctor != null) {
                model.addAttribute("fullName", doctor.getFullName());
                session.setAttribute("loggedDoctorId",  doctor.getDoctorId()); 
                System.out.println("loggedDoctorId" + doctor.getDoctorId());
            }
            return "DoctorHome"; 
        }
        
        System.out.println("enter");

        if (user.getRole() == UserEntity.Role.PATIENT) {
            PatientDetailseEntity pat = patientRepo.findByLoginUser(user);
            if (pat != null) {
            	session.setAttribute("patientID", pat.getPatientId());
            	   System.out.println("Patient ID: " + pat.getPatientId());
            }
              
            return "PatientHome"; 
        }

        if (user.getRole() == UserEntity.Role.STAFF) 
        {
        StaffDetailsEntity staffs =  staffRepo.findByLoginUser(user);
        if(staffs!= null) {
        	session.setAttribute("staffsID", staffs.getStaffId());
        	model.addAttribute("staff",staffs);
     	   System.out.println("staff ID:  " + staffs.getStaffId());
     	   System.out.println(staffs.getLoginUser().getUsername());
        	
        	
        }
        return "StaffHome";
        }
//        if (user.getRole() == UserEntity.Role.STAFF) return "redirect:/staff/dashboard";

        model.addAttribute("error", "Unknown role");
        return "Login";
    }


   
    
    @GetMapping("/Patientlog")
    public String PatientloginPage() {
        return "Login"; 
    }
    
    @GetMapping("/Patienthome")
    public String Patienthome() {
        return "PatientHome"; 
    }
    
    
    
    @PostMapping("/Patientlogin")
    public String patientlogin(String email, String password, Model model, HttpSession session) {
        UserEntity user = userRepo.findByEmailAndPassword(email, password);

        if (user == null) {
            model.addAttribute("error", "Invalid email or password");
            return "Login"; 
        }

       
     
        System.out.println("enter");

        if (user.getRole() == UserEntity.Role.PATIENT) {
            PatientDetailseEntity pat = patientRepo.findByLoginUser(user);
            if (pat != null) {
            	session.setAttribute("patientID", pat.getPatientId());
            	   System.out.println("Patient ID: " + pat.getPatientId());
            	   model.addAttribute("patient",pat);
            }
              
            return "PatientHome"; 
        }

      
        model.addAttribute("error", "Unknown role");
        return "Login";
    }
    @GetMapping("doctorhome")
    public String homes() {
    	return "StaffHome";
    }

}
