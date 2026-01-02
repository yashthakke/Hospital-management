package com.controller;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.stream.Collectors;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.entity.AdminEntity;
import com.entity.DepartmentEntity;
import com.entity.DepartmentTimeEntity;
import com.entity.FollowuplabRequestEntity;
import com.entity.LabTestResultEntity;
import com.entity.StaffDetailsEntity;
import com.entity.TestEntity;
import com.entity.labFollowupTestResultEntity;
import com.repositary.AdminRepositary;
import com.repositary.DepartmentRepositary;
import com.repositary.DepartmentTimeRepositary;
import com.repositary.FollowuplabRequestRepositary;
import com.repositary.StaffDetailsRepository;
import com.repositary.TestRepositary;
import com.repositary.labFollowupTestResultRepositary;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class DepartmentController {
	@Autowired
	Cloudinary cloudinary;
	@Autowired
	private TestRepositary testRepo;
	@Autowired
	private FollowuplabRequestRepositary followlab;
	@Autowired
	private DepartmentTimeRepositary depTimerepo;

	@Autowired
	private AdminRepositary adminRepo;

	@Autowired
	private DepartmentRepositary depRepo;

	@Autowired
	private StaffDetailsRepository staffRepo;
	
	@Autowired
	private labFollowupTestResultRepositary labtest;

	@GetMapping("/Departments")
	public String openDepartmentForm(Model model) {
		List<StaffDetailsEntity> staffList = staffRepo.findAll();
		
		model.addAttribute("staffList", staffList);
		return "newDepartment";
	}

	@PostMapping("/saveDepartment")
	public String saveDepartment(HttpSession session, DepartmentEntity dep, Long staffId) {

		Integer adminId = (Integer) session.getAttribute("adminID");
		if (adminId == null)
			return "redirect:/admin";

		AdminEntity admin = adminRepo.findById(adminId).orElseThrow(() -> new RuntimeException("Admin not found"));
		dep.setAdmin(admin);

		// Save department first
		depRepo.save(dep);

		// Assign a single staff (if selected)
		if (staffId != null) {
			StaffDetailsEntity staff = staffRepo.findById(staffId)
					.orElseThrow(() -> new RuntimeException("Staff not found"));
			staff.setDepartment(dep); // link staff -> department
			staffRepo.save(staff);
		}

		return "redirect:/adminHome";
	}
//	@GetMapping("manageMember")
//	public String manages(Model model) {
//		List<DepartmentEntity> deps =  depRepo.findAll();
//		List<DepartmentTimeEntity> schedules = depTimerepo.findAll(); ;
//		 model.addAttribute("schedules", schedules);
//
//		model.addAttribute("departments",deps);
//		return "ViewDepartment";
//	}
	@GetMapping("manageMember")
	public String manages(Model model) {
	    List<DepartmentEntity> allDeps = depRepo.findAll();
	    List<DepartmentTimeEntity> schedules = depTimerepo.findAll();

	    // Merge departments by exact name (case-sensitive)
	    Map<String, DepartmentEntity> mergedDeps = new LinkedHashMap();
	    for (DepartmentEntity dep : allDeps) {
	        if (!mergedDeps.containsKey(dep.getDepartmentName())) {
	          
	            DepartmentEntity copy = new DepartmentEntity();
	            copy.setDepartmentId(dep.getDepartmentId());
	            copy.setDepartmentName(dep.getDepartmentName());
	            copy.setStaffList(new ArrayList<>());
	            mergedDeps.put(dep.getDepartmentName(), copy);
	        }
	        mergedDeps.get(dep.getDepartmentName()).getStaffList().addAll(dep.getStaffList());
	    }

	    model.addAttribute("departments", new ArrayList<>(mergedDeps.values()));
	    model.addAttribute("schedules", schedules);

	    return "ViewDepartment";
	}

	@PostMapping("/saveDepartmentTime")
	public String saveWeeklyShift(
	        DepartmentTimeEntity schedule,  Integer departmentId, Long staffId, HttpSession session) {

	    Integer adminId = (Integer) session.getAttribute("adminID");
	    if (adminId == null) {
	        throw new RuntimeException("Admin not logged in");
	    }

	    DepartmentEntity department = depRepo.findById(departmentId)
	            .orElseThrow(() -> new RuntimeException("Department not found"));

	    StaffDetailsEntity staff = staffRepo.findById(staffId)
	            .orElseThrow(() -> new RuntimeException("Staff not found"));

	    if (schedule.getShiftEndTime().isBefore(schedule.getShiftStartTime())) {
	        throw new IllegalArgumentException("Shift end time must be after start time");
	    }

	    LocalDate startDate = schedule.getWeekStartDate();

	    for (int i = 0; i < 7; i++) {

	    	  DepartmentTimeEntity weeklySchedule = new DepartmentTimeEntity();
	        weeklySchedule.setDep(department);
	        weeklySchedule.setStaff(staff);
	        weeklySchedule.setShiftStartTime(schedule.getShiftStartTime());
	        weeklySchedule.setShiftEndTime(schedule.getShiftEndTime());
	        weeklySchedule.setWeekStartDate(startDate.plusDays(i));

	        depTimerepo.save(weeklySchedule);
	    }

	    return "redirect:/departments";
	}


	
	@GetMapping("viewfollowupslab")
	public String display(Model model) {
	    List<FollowuplabRequestEntity> follows = followlab.findAll();

	    // For each follow-up lab request, get the list of test names
	    for (FollowuplabRequestEntity f : follows) {
	        List<String> testNames = new ArrayList<>();

	        if (f.getTestIds() != null && !f.getTestIds().isEmpty()) {
	            // Split comma-separated IDs
	            String[] ids = f.getTestIds().split(",");
	            for (String idStr : ids) {
	                Long testId = Long.parseLong(idStr.trim());
	                TestEntity test = testRepo.findById(testId).orElse(null);
	                if (test != null) {
	                    testNames.add(test.getName()); // get test name
	                }
	            }
	        }

	        // Store test names directly in the request object for easy access in JSP
	        f.setTestIds(String.join(", ", testNames));
	    }

	    model.addAttribute("follows", follows);
	    return "followupTestresult";
	}
	@GetMapping("addFollowupDetails")
	public String adddetails(Long labRequestId, Model model, HttpSession session) {
	    Long staffId = (Long) session.getAttribute("staffsID");
	    if (staffId == null) return "redirect:/login";

	    FollowuplabRequestEntity request = followlab.findById(labRequestId)
	            .orElseThrow(() -> new RuntimeException("Request not found"));

	    List<TestEntity> tests = testRepo.findAll();

	    // Convert comma-separated testIds into a List<Long>
	    List<Long> testIdList = new ArrayList<>();
	    if (request.getTestIds() != null && !request.getTestIds().trim().isEmpty()) {
	        for (String s : request.getTestIds().split(",")) {
	            try {
	                testIdList.add(Long.parseLong(s.trim()));
	            } catch (NumberFormatException e) {
	                // skip invalid IDs
	            }
	        }
	    }

	    model.addAttribute("tests", tests);
	    model.addAttribute("testIdList", testIdList); // safe list
	    model.addAttribute("labRequest", request);

	    return "addTestDetailsfollowups";
	}
	@PostMapping("/saveFollowupResult")
	public String saveFollowupResults(
	        Long labRequestId,
	        HttpSession session,
	        Model model,
	        MultipartFile[] resultPdfs,           // uploaded PDFs
	        String[] resultValues,                // results
	        String[] units,
	        String[] normalRanges,
	        String[] abnormalFlags,
	        String[] technicianRemarks
	) {
	    // --- Check session staff ---
  Long staffId = (Long) session.getAttribute("staffsID");
	    if (staffId == null) {
	        System.out.println("Session expired or staff ID not found!");
	        System.out.println(staffId);
	        
	        model.addAttribute("error", "Session expired. Please login again.");
	        return "redirect:/login";
	    }

	    // --- Check labRequestId ---
	    if (labRequestId == null) {
	        System.out.println("Lab Request ID is missing from the form!");
	        model.addAttribute("error", "Lab Request ID is missing.");
	        return "followupList";
	    }

	    // --- Fetch staff and lab request safely ---
	    StaffDetailsEntity staff = staffRepo.findById(staffId).orElse(null);
	    FollowuplabRequestEntity labRequest = followlab.findById(labRequestId).orElse(null);

	    if (staff == null || labRequest == null) {
	        System.out.println("Staff or Lab Request not found! staffId=" + staffId + ", labRequestId=" + labRequestId);
	        model.addAttribute("error", "Staff or Lab Request not found.");
	        return "followupList";
	    }

	    // --- Parse test IDs from comma-separated string ---
	    List<Long> testIdList = new ArrayList<>();
	    if (labRequest.getTestIds() != null && !labRequest.getTestIds().trim().isEmpty()) {
	        for (String s : labRequest.getTestIds().split(",")) {
	            try {
	                testIdList.add(Long.parseLong(s.trim()));
	            } catch (NumberFormatException e) {
	                System.out.println("Invalid test ID skipped: " + s);
	            }
	        }
	    }

	    // --- Fetch test entities ---
	    List<TestEntity> tests = testRepo.findAllById(testIdList);

	    System.out.println("Saving results for LabRequest ID: " + labRequestId);
	    System.out.println("Tests to save: " + testIdList);
	    System.out.println("Result values length: " + (resultValues != null ? resultValues.length : 0));
	    System.out.println("PDFs length: " + (resultPdfs != null ? resultPdfs.length : 0));

	    // --- Loop through tests and save results ---
	    for (int i = 0; i < tests.size(); i++) {
	        TestEntity test = tests.get(i);

	        labFollowupTestResultEntity result = new labFollowupTestResultEntity();
	        result.setLabRequest(labRequest);
	        result.setTest(test);

	        // --- Assign values safely ---
	        result.setResultValue(resultValues != null && i < resultValues.length ? resultValues[i] : null);
	        result.setUnit(units != null && i < units.length ? units[i] : null);
	        result.setNormalRange(normalRanges != null && i < normalRanges.length ? normalRanges[i] : null);
	        result.setAbnormalFlag(abnormalFlags != null && i < abnormalFlags.length ? abnormalFlags[i] : null);
	        result.setTechnicianRemarks(technicianRemarks != null && i < technicianRemarks.length ? technicianRemarks[i] : null);

	        System.out.println("Test ID " + test.getTestId() + ": " +
	                "Result=" + result.getResultValue() + ", Unit=" + result.getUnit() +
	                ", NormalRange=" + result.getNormalRange());

	        // --- Upload PDF to Cloudinary if exists ---
	        if (resultPdfs != null && i < resultPdfs.length) {
	            MultipartFile file = resultPdfs[i];
	            if (!file.isEmpty()) {
	                try {
	                    Map uploadResult = cloudinary.uploader().upload(file.getBytes(),
	                            ObjectUtils.asMap("resource_type", "auto"));
	                    String fileUrl = (String) uploadResult.get("secure_url");
	                    result.setResultPdfPath(fileUrl);
	                    System.out.println("Uploaded PDF URL: " + fileUrl);
	                } catch (Exception e) {
	                    System.out.println("Cloudinary upload failed for Test ID " + test.getTestId());
	                    e.printStackTrace();
	                }
	            }
	        }

	        // --- Set staff and verification info ---
	        result.setLabStaff(staff);
	        result.setVerified(true);
	        result.setVerifiedAt(LocalDateTime.now());
	        result.setStatus("COMPLETED");

	        labtest.save(result);
	    }

	    model.addAttribute("message", "Results saved successfully!");
	    return "followupList";
	}
	
	@GetMapping("viewtestfollow")
	public String viewres(HttpSession session,Model model) {
		  Long staffId = (Long) session.getAttribute("staffsID");
		    if (staffId == null) return "redirect:/login";
		    List<FollowuplabRequestEntity> follows = followlab.findAll();
		    List<labFollowupTestResultEntity> labs =labtest.findAll();

		    // For each follow-up lab request, get the list of test names
		    for (FollowuplabRequestEntity f : follows) {
		        List<String> testNames = new ArrayList<>();

		        if (f.getTestIds() != null && !f.getTestIds().isEmpty()) {
		            // Split comma-separated IDs
		            String[] ids = f.getTestIds().split(",");
		            for (String idStr : ids) {
		                Long testId = Long.parseLong(idStr.trim());
		                TestEntity test = testRepo.findById(testId).orElse(null);
		                if (test != null) {
		                    testNames.add(test.getName()); // get test name
		                }
		            }
		        }

		        // Store test names directly in the request object for easy access in JSP
		        f.setTestIds(String.join(", ", testNames));
		    }
		    model.addAttribute("follows", follows);
		    model.addAttribute("labs", labs);
		    
		    return "viewentireTest";
		    
		    
		    
	}
	
	
	@GetMapping("/viewFollowupResult")
	public String viewFollowupResult(Long labRequestId, Model model) {
	    // Fetch the follow-up request by ID
	    FollowuplabRequestEntity labRequest = followlab.findByFollowuplabRequestId(labRequestId);
	    if (labRequest == null) {
	        return "redirect:/viewtestfollow"; // or show an error page
	    }

	    // Convert test IDs to test names for display
	    List<String> testNames = new ArrayList<>();
	    if (labRequest.getTestIds() != null && !labRequest.getTestIds().isEmpty()) {
	        String[] ids = labRequest.getTestIds().split(",");
	        for (String idStr : ids) {
	            Long testId = Long.parseLong(idStr.trim());
	            TestEntity test = testRepo.findById(testId).orElse(null);
	            if (test != null) {
	                testNames.add(test.getName());
	            }
	        }
	    }
	    labRequest.setTestIds(String.join(", ", testNames));

	    // Fetch all test results for this follow-up request
	    List<labFollowupTestResultEntity> testResults = labtest.getResultsByLabRequest(labRequest);

	    // Add to model
	    model.addAttribute("labRequest", labRequest);
	    model.addAttribute("testResults", testResults);

	    return "viewFollowupResult"; // JSP for a single request
	}

	


 	


}
