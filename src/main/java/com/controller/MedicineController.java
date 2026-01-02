package com.controller;

import java.util.List;
import java.util.Map;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.entity.AdminEntity;
import com.entity.MedicineEntity;
import com.entity.MedicineRestockEntity;
import com.repositary.AdminRepositary;
import com.repositary.MedicineRepositary;
import com.repositary.MedicineRestockRepositary;
import com.repositary.UserRepository;
import jakarta.servlet.http.HttpSession;

@Controller
public class MedicineController {

    private final UserRepository userRepository;
	
	@Autowired
	MedicineRestockRepositary meds;
	@Autowired
	private AdminRepositary adminRepository;
	@Autowired
	MedicineRepositary medicines;
	
	@Autowired
	Cloudinary cloud;

    MedicineController(UserRepository userRepository) {
        this.userRepository = userRepository;
    }
	
	@GetMapping("Medicines")
	public String viewPatient(Model model, HttpSession session) {

	   
	    Object adminId = session.getAttribute("adminID");

	    if (adminId == null) {
	       
	        model.addAttribute("error", "Please login first");
	        return "AdminLogin";
	    }

	   

	    return "Medicine-form";
	}

	@PostMapping("/saveMedicine")
	public String addMedicine(MedicineEntity medicine, HttpSession session) {
	    try {
	        // 1. Set admin
	        Integer adminId = (Integer) session.getAttribute("adminID");
	        if (adminId != null) {
	            AdminEntity admin = adminRepository.findById(adminId).orElse(null);
	            medicine.setAdmin(admin);
	        }

	        
	        if (medicine.getImageFile() != null && !medicine.getImageFile().isEmpty()) {
	            Map uploadResult = cloud.uploader().upload( medicine.getImageFile().getBytes(),
	                ObjectUtils.asMap("resource_type", "auto")
	            );
	            medicine.setImagePath(uploadResult.get("secure_url").toString());
	        }

	        
	        medicines.save(medicine);

	    } catch (Exception e) {
	        e.printStackTrace();
	        return "redirect:/Medicines?error=Could not save medicine";
	    }

	    return "redirect:/adminHome?success=Medicine added successfully";
	}
	
	@GetMapping("ViewMedicine")
	public String viewMedicines(Model model) {
		List<MedicineEntity> meds =  medicines.findAll();
		model.addAttribute("medicines", meds);
		return "ListMedicine";
	}
	@GetMapping("restock")
	public String addnew(Long medicineId , Model model) {
		   Optional<MedicineEntity> medOpt = medicines.findById(medicineId);
		   if(!medOpt.isPresent()) {
		        model.addAttribute("error", "Invalid Medicine selected.");
		        return "restock"; // JSP page for restock
		    }
		    model.addAttribute("medicine", medOpt.get());
		    System.out.println(medOpt.get());
		return "newstock";
	}
	@PostMapping("saveRestock")
	public String savestock(MedicineRestockEntity med , Long medicineId) {
		MedicineEntity medicine = medicines.findById(medicineId)
		            .orElseThrow(() -> new RuntimeException("Medicine not found"));
		  med.setMedicine(medicine);

		meds.save(med);
		
		
		
		return "redirect:/ViewMedicine" ;
	}
	
	@GetMapping("/viewRestocks")
	public String viewRestocks(Model model) {
		List<MedicineRestockEntity> restockList = meds.findAll();
	    model.addAttribute("restocks",restockList );
	    return "viewRestocks";
	}
	



}
