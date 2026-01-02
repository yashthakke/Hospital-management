package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import com.entity.DepartmentEntity;
import com.entity.LabRequestEntity;
import com.entity.MedicineEntity;
import com.entity.OtherStaffEntity;
import com.entity.StaffDetailsEntity;
import com.entity.TestEntity;
import com.repositary.LabRepositary;
import com.repositary.MedicineRepositary;
import com.repositary.OtherstaffRepo;
import com.repositary.TestRepositary;

import jakarta.servlet.http.HttpSession;

@Controller
public class ViewMytestController {
	@Autowired
	OtherstaffRepo staffRepo;
	
	@Autowired
	LabRepositary labRequestRepo;
	@Autowired
	TestRepositary test;
	@Autowired
	MedicineRepositary medicineRepo;
	
	@GetMapping("/assignedDepartment")
	public String viewDepartment(HttpSession session, Model model) {
	    Long staffId = (Long) session.getAttribute("staffsID");
	    if (staffId == null) {
	        return "redirect:/login"; 
	    }

	    StaffDetailsEntity staff = staffRepo.findById(staffId)
	            .orElseThrow(() -> new RuntimeException("Staff not found"));

	    model.addAttribute("staff", staff);

	    if (staff.getDepartment() != null && staff.getDepartment().getDepartmentName() != null) {
	        String deptName = staff.getDepartment().getDepartmentName().trim();

	        if (deptName.equalsIgnoreCase("Lab Test")) {
	            List<LabRequestEntity> labRequests = labRequestRepo.findAll();
	            model.addAttribute("departmentType", "Lab Test");
	            model.addAttribute("labRequests", labRequests);
	            return "viewDep"; 
	        } else if (deptName.equalsIgnoreCase("pharmacy")) {
	            List<MedicineEntity> medicines = medicineRepo.findAll();
	            model.addAttribute("departmentType", "Pharmacy");
	            model.addAttribute("medicines", medicines);
	            return "MedicineList";
	        } else {
	            model.addAttribute("departmentType", "Other");
	        }
	    }
	    return null;

	  // Single JSP for all
	}

//	@GetMapping("/assignedDepartment")
//	public String viewDepartment(HttpSession session, Model model) {
//	    Long staffId = (Long) session.getAttribute("staffsID");
//	    if (staffId == null) {
//	        return "redirect:/login";
//	    }
//
//	    StaffDetailsEntity staff = staffRepo.findById(staffId)
//	            .orElseThrow(() -> new RuntimeException("Staff not found"));
//
//	    model.addAttribute("staff", staff);
//
//	     Fetch all lab requests for testing
//	    List<LabRequestEntity> labRequests = labRequestRepo.findAll();
//	    List<TestEntity> tests =  test.findAll();
//	    System.out.println("Lab requests fetched: " + labRequests.size());
//	    model.addAttribute("labRequests", labRequests);
//	    model.addAttribute("tests", tests);
//
//
//	    return "viewDep";
//	}

}
