package com.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;

import com.entity.AdminEntity;
import com.entity.TestEntity;
import com.repositary.AdminRepositary;
import com.repositary.TestRepositary;

import jakarta.servlet.http.HttpSession;

@Controller
public class TestController {
	
	@Autowired
	AdminRepositary adminRepo;
	@Autowired
	TestRepositary test;
	
	@GetMapping("Testadd")
	public String viewTest() {
		return  "AddTest";
				
	}
	
	
	@PostMapping("saveTest")
	public String saveTest(HttpSession session, TestEntity testEntity) {
	    Integer adminId = (Integer) session.getAttribute("adminID");
	    if (adminId != null) {
	        AdminEntity admin = adminRepo.findById(adminId)
	                .orElseThrow(() -> new RuntimeException("Admin not found"));

	        testEntity.setAdmin(admin); 
	        test.save(testEntity);  

	        return "redirect:/adminHome";
	    }
	    return "redirect:/admin";
	}

	@GetMapping("ViewTest")
	public String  Datas(Model model , HttpSession session) {
		List<TestEntity> tlisttest = test.findAll();
		model.addAttribute("tests",tlisttest);
		Integer adminId = (Integer) session.getAttribute("adminID");
        if (adminId != null) {
        	
        	return 	"ListTest";        	
           
        }
        return "redirect/:admin";
		
	
	}

}
