package com.controller;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.entity.AdminEntity;
import com.entity.DoctorEntity;
import com.entity.MedicineEntity;
import com.entity.MedicineRestockEntity;
import com.entity.OtherStaffEntity;
import com.entity.PatientDetailseEntity;
import com.entity.StaffDetailsEntity;
import com.entity.UserEntity;
import com.entity.UserEntity.Status;
import com.repositary.AdminRepositary;
import com.repositary.DoctorRepository;
import com.repositary.MedicineRepositary;
import com.repositary.MedicineRestockRepositary;
import com.repositary.NurseRepositary;
import com.repositary.PatientRepository;
import com.repositary.StaffDetailsRepository;
import com.repositary.UserRepository;
import com.service.PermissionService;

import jakarta.servlet.http.HttpSession;

@Controller
public class AdminController {
	@Autowired
	AdminRepositary adminRepo;
	@Autowired
	PermissionService permissionService;
	
	@Autowired
	MedicineRestockRepositary meds;
	
	   @Autowired
	    private UserRepository userRepo;

	    @Autowired
	    private DoctorRepository doctorRepo;

	    @Autowired
	    private NurseRepositary nurseRepo;

	    @Autowired
	    private StaffDetailsRepository staffRepo;
	    
	    @Autowired
	    MedicineRepositary medicineRepo;
	    
	    @Autowired
	    private PatientRepository patientRepo;
	   
	
	    @GetMapping("/admin")
	    public String loginAdmin() {
	        return "AdminLogin";
	    }
	    
	    @GetMapping("/adminHome")
	    public String Adminhome() {
	        return "AdminHome";
	    }

	    @PostMapping("/adminLogin")
	    public String adminLogin(String email, String password, Model model, HttpSession session, AdminEntity admins) {
	        try {
	            AdminEntity adminList = adminRepo.findByEmailAndPassword(email, password);
	            if (adminList != null )
 {
	                session.setAttribute("loggedAdmin", adminList);
	                session.setAttribute("adminID", adminList.getAdminID());

	               
	                return "AdminHome";
	            } else {
	                model.addAttribute("error", "Invalid email or password");
	                return "AdminLogin";
	            }
	        } catch (Exception e) {
	            e.printStackTrace();
	            model.addAttribute("error", "Something went wrong. Please try again.");
	            return "AdminLogin";
	        }
	    }

	
	@GetMapping("listPatient")
	public String  viewPatient(Model model ) {
		List<PatientDetailseEntity> users =  patientRepo.findAll();
		   model.addAttribute("users", users); 
		return "ListPatient";
	}
	
	
	
	@GetMapping("ListStaff")
	public String viewStaff(Model model) {

	    List<DoctorEntity> pendingDoctors = doctorRepo.findAll().stream()
	            .filter(d -> d.getLoginUser().getStatus() == UserEntity.Status.PENDING)
	            .toList();

	    List<OtherStaffEntity> pendingNurses = nurseRepo.findAll().stream()
	            .filter(n -> n.getLoginUser().getStatus() == UserEntity.Status.PENDING)
	            .toList();

	    List<StaffDetailsEntity> pendingStaff = staffRepo.findAll().stream()
	            .filter(s -> s.getLoginUser().getStatus() == UserEntity.Status.PENDING)
	            .toList();

	    model.addAttribute("doctors", pendingDoctors);
	    model.addAttribute("nurses", pendingNurses);
	    model.addAttribute("staffList", pendingStaff);

	    return "ViewStaff";
	}

	
	
	
	@GetMapping("viewPatient")
	public String viewData( Integer patientId, Model model) {
	    Optional<PatientDetailseEntity> optionalPatient = patientRepo.findById(patientId);

	    if (optionalPatient.isPresent()) {
	    
	        model.addAttribute("patient", optionalPatient.get());
	        return "SpeficPatient";
	    } else {
	        
	        return "redirect:/listPatient";
	    }
	}
	@PostMapping("accept")
	public String accept(Model model ,@RequestParam("id") Long id) {
		
		UserEntity user = userRepo.findById(id)
	            .orElseThrow(() -> new RuntimeException("User not found"));
		System.out.println("id"+id);
		System.out.println("users"+user);
		 user.setStatus(Status.APPROVED);
		 
		 permissionService.sendAcceptMail(user.getEmail(), user.getUsername());
		    userRepo.save(user);
		return "redirect:/ListStaff"; 
		
	}
	
	@PostMapping("reject")
	public String reject(Model model ,@RequestParam("id") Long id) {
		
		UserEntity user = userRepo.findById(id)
	            .orElseThrow(() -> new RuntimeException("User not found"));
		System.out.println("id"+id);
		System.out.println("users"+user);
		 user.setStatus(Status.REJECTED);
		 
		 permissionService.sendRejectMail(user.getEmail(), user.getUsername());
		    userRepo.save(user);
		return "redirect:/ListStaff"; 
		
	}
	
	
	@GetMapping("ListallStaff")
	public String viewallStaff(Model model) {

	    List<DoctorEntity> pendingDoctors = doctorRepo.findAll();
	           

	    List<OtherStaffEntity> pendingNurses = nurseRepo.findAll();
	           
	    List<StaffDetailsEntity> pendingStaff = staffRepo.findAll();
	            

	    model.addAttribute("doctors", pendingDoctors);
	    model.addAttribute("nurses", pendingNurses);
	    model.addAttribute("staffList", pendingStaff);

	    return "AllViewStaff";
	}
	@GetMapping("increasestock")
	public String newmed(Model model) {
		List<MedicineRestockEntity> restockList = meds.findAll();
	    model.addAttribute("restockList",restockList );
		return "MedcinePermission";
		
	}
	
	@PostMapping("/processRestock")
	public String processRestock(
	         Long restockId,
	         String action) {

	    MedicineRestockEntity restock = meds.findById(restockId).orElse(null);
	    if (restock == null) {
	        return "redirect:/restockList";
	    }

	    if (!"Pending".equals(restock.getStatus())) {
	        return "redirect:/restockList";
	    }

	    if ("reject".equals(action)) {
	        restock.setStatus("Rejected");
	        meds.save(restock);
	        return "redirect:/restockList";
	    }

	    if (!"accept".equals(action)) {
	        return "redirect:/restockList";
	    }

	    MedicineEntity med = restock.getMedicine();
	    if (med == null) {
	        return "redirect:/restockList";
	    }

	    Integer addedQty = restock.getAddedQuantity();
	    Integer oldQty = med.getStockQuantity() == null ? 0 : med.getStockQuantity();

	    if (addedQty != null) {
	        if ("Low Stock".equals(restock.getReason())) {
	            med.setStockQuantity(oldQty + addedQty);
	        } else {
	            med.setStockQuantity(addedQty);
	        }
	    }

	    if (restock.getNewExpiry() != null) {
	        med.setExpiry(restock.getNewExpiry());
	    }

	    medicineRepo.save(med);

	    restock.setStatus("Accepted");
	    meds.save(restock);

	    return "redirect:/restockList";
	}

    
	
	
	

}
