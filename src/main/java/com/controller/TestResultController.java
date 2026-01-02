package com.controller;

import com.cloudinary.Cloudinary;
import com.cloudinary.utils.ObjectUtils;
import com.entity.LabRequestEntity;
import com.entity.LabTestResultEntity;
import com.entity.ScheduleEntity;
import com.entity.StaffDetailsEntity;
import com.entity.TestEntity;
import com.repositary.LabRepositary;
import com.repositary.StaffDetailsRepository;
import com.repositary.TestRepositary;
import com.repositary.labTestResultRepository;

import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;

@Controller
public class TestResultController {

    @Autowired
    private LabRepositary labRequestRepository;

    @Autowired
    private TestRepositary testRepository;

    @Autowired
    private labTestResultRepository labResultRepository;

    @Autowired
    private StaffDetailsRepository staffRepo;

    @Autowired
    private Cloudinary cloudinary;

    // ===============================
    // Update Lab Request Status
    // ===============================
    @GetMapping("/updateLabStatus")
    public String updateLabStatus(@RequestParam Long id,
                                  @RequestParam String status) {

        LabRequestEntity request = labRequestRepository.findById(id).orElse(null);
        if (request != null) {
            request.setStatus(status);
            labRequestRepository.save(request);
        }
        return "redirect:/staff/dashboard";
    }

    // ===============================
    // Show Add Result Form
    // ===============================
    @GetMapping("/addTestResult")
    public String addTestResultForm(@RequestParam Long id,
                                    Model model,
                                    HttpSession session) {

        Long staffId = (Long) session.getAttribute("staffsID");
        if (staffId == null) {
            return "redirect:/login";
        }

        LabRequestEntity request =
                labRequestRepository.findById(id).orElse(null);

        if (request == null) {
            return "redirect:/staff/dashboard?error=Request not found";
        }

        List<TestEntity> tests = testRepository.findAll();

        model.addAttribute("tests", tests);
        model.addAttribute("stest", request.getTestIds());

        // 🔴 THIS IS THE MOST IMPORTANT LINE
        model.addAttribute("labRequest", request);

        return "TestResult";
    }

    // ===============================
    // Save Lab Test Result
    // ===============================
    @PostMapping("/saveLabResult")
    public String saveLabResult(
            HttpSession session,
            @RequestParam("labRequestId") Long labRequestId,
            @RequestParam(value = "reportFile", required = false) MultipartFile reportFile,
            LabTestResultEntity result) {

        try {
            // ✅ Staff from session
            Long staffId = (Long) session.getAttribute("staffsID");
            if (staffId == null) {
                return "redirect:/login";
            }

            StaffDetailsEntity staff =
                    staffRepo.findById(staffId).orElse(null);
            if (staff == null) {
                return "redirect:/login";
            }

            // ✅ Lab Request (MANDATORY)
            LabRequestEntity labRequest =
                    labRequestRepository.findById(labRequestId).orElse(null);
            if (labRequest == null) {
                return "redirect:/staff/dashboard?error=Invalid lab request";
            }

            // 🔗 Required relations
            result.setLabRequest(labRequest);
            result.setLabStaff(staff);

            // 📄 Upload report (optional)
            if (reportFile != null && !reportFile.isEmpty()) {
                Map uploadResult = cloudinary.uploader().upload(
                        reportFile.getBytes(),
                        ObjectUtils.asMap("resource_type", "auto")
                );
                result.setResultPdfPath(
                        uploadResult.get("secure_url").toString()
                );
            }

            // 💾 SAVE RESULT
            labResultRepository.save(result);

            // (Optional) update request status  
            labRequest.setStatus("COMPLETED");
            labRequestRepository.save(labRequest);

            return "redirect:/staff/dashboard?success=Result saved successfully";

        } catch (Exception e) {
            e.printStackTrace();
            return "redirect:/staff/dashboard?error=Could not save result";
        }
    }
    @GetMapping("viewresult")
    public String view(Model model) {
    	List<LabTestResultEntity> test = labResultRepository.findAll();
    	model.addAttribute("testlist",test);
    	return "ViewTestDept";
    }
    
    @GetMapping("doctorviewreport")
	public String viewSchedule(HttpSession session, Model model) {
	    Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");

	    if (doctorId == null) {
	        return "redirect:/login";
	    }

	   
	    List<LabTestResultEntity> schedules = labResultRepository.findByLabRequest_Doctor_DoctorId(doctorId);

	  

	    model.addAttribute("schedules", schedules); 
	    return "ViewpatientResult";
	}
}
