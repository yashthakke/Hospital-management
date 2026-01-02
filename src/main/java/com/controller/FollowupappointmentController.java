package com.controller;

import java.math.BigDecimal;
import java.util.*;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.ui.Model;

import com.entity.*;
import com.repositary.*;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;

@Controller
public class FollowupappointmentController {
	  @Autowired private AppointmentRepositary appointmentRepo;
	    @Autowired private DoctorRepository  doctorRepo;
	    @Autowired private PatientRepository patientRepo;
	
    @Autowired private FollowupRepositary followupRepo;
    @Autowired private MedicineRepositary medRepo;
    @Autowired private TestRepositary testRepo;
    @Autowired private FollowupPrescriptionRepositary followupMedicineRepo;
    @Autowired private FollowuplabRequestRepositary labRequestRepo;
    @Autowired private FollowupAppointmentRepositary followupAppointmentRepo;
    @Autowired private FollowupCostRepositary appointmentCostRepo;

	@Autowired
	private labFollowupTestResultRepositary labtest;

	@PostMapping("/saveFollowupAppointment")
	@Transactional
	public String saveFollowupAppointment(
	         Long followupId,
	        @RequestParam(required = false) String diagnosisNotes,
	        @RequestParam(required = false) String[] testIds,
	        @RequestParam(required = false) String[] medicineIds,
	        @RequestParam Map<String, String> allRequestParams // to fetch dynamic fields like days_ and dosage_
	) {

	    // ---------------- 1. LOAD FOLLOWUP ----------------
	    FollowupEntity followup = followupRepo.findById(followupId)
	            .orElseThrow(() -> new RuntimeException("Follow-up not found"));

	    // ---------------- 2. CREATE FOLLOWUP APPOINTMENT ----------------
	    FollowupAppointmentEntity appointment = new FollowupAppointmentEntity();
	    appointment.setFollowup(followup);
	    appointment.setDoctor(followup.getDoctor());
	    appointment.setPatient(followup.getPatient());
	    appointment.setParentAppointment(followup.getAppointment());
	    appointment.setVisitDate(followup.getFollowupDate());
	    appointment.setVisitTime(followup.getFollowupTime());
	    appointment.setDiagnosisNotes(diagnosisNotes);
	    appointment.setStatus("COMPLETED");

	    followupAppointmentRepo.save(appointment);

	    // ---------------- 3. LAB TESTS ----------------
	    double labCost = 0;
	    if (testIds != null && testIds.length > 0) {
	        FollowuplabRequestEntity lab = new FollowuplabRequestEntity();
	        lab.setDoctor(followup.getDoctor());
	        lab.setPatient(followup.getPatient());
	        lab.setAppointment(appointment);
	        lab.setTestIds(String.join(",", testIds));
	        lab.setStatus("Pending");
	        labRequestRepo.save(lab);

	        for (String tid : testIds) {
	            TestEntity test = testRepo.findById(Long.parseLong(tid))
	                    .orElseThrow(() -> new RuntimeException("Test not found: " + tid));
	            labCost += test.getCost();
	        }
	    }

	    // ---------------- 4. MEDICINES / PRESCRIPTIONS ----------------
	    double medicineCost = 0;
	    if (medicineIds != null && medicineIds.length > 0) {
	        for (String mid : medicineIds) {

	            MedicineEntity med = medRepo.findById(Long.parseLong(mid))
	                    .orElseThrow(() -> new RuntimeException("Medicine not found"));

	            // Fetch dynamic parameters
	            int days = 1;
	            int qtyPerDose = 0;
	            try {
	                days = Integer.parseInt(allRequestParams.getOrDefault("days_" + mid, "1"));
	                qtyPerDose = Integer.parseInt(allRequestParams.getOrDefault("quantities_" + mid, "0"));
	            } catch (NumberFormatException ignored) {}

	            String[] dosageArr = requestParamToArray(allRequestParams, "dosage_" + mid);
	            Set<String> dosageSet = dosageArr != null ? new HashSet<>(Arrays.asList(dosageArr)) : new HashSet<>();

	            // If qtyPerDose is 0, calculate from dosageSet size
	            if (qtyPerDose == 0) {
	                qtyPerDose = dosageSet.size();
	            }

	            int totalQty = qtyPerDose * days;

	            // Stock validation
	            if (med.getStockQuantity() < totalQty) {
	                throw new RuntimeException("Insufficient stock for " + med.getName());
	            }

	            // Deduct stock
	            med.setStockQuantity(med.getStockQuantity() - totalQty);
	            medRepo.save(med);

	            // Save prescription
	            FollowupPrescriptionEntity prescription = new FollowupPrescriptionEntity();
	            prescription.setFollowupAppointment(appointment);
	            prescription.setMedicine(med);
	            prescription.setQuantityPerDose(qtyPerDose);
	            prescription.setDays(days);
	            prescription.setDosage(dosageSet);
	            prescription.setInstructions(allRequestParams.getOrDefault("instructions_" + mid, ""));
	            prescription.setUnitPrice(BigDecimal.valueOf(med.getPricePerUnit()));

	            followupMedicineRepo.save(prescription);

	            medicineCost += med.getPricePerUnit() * totalQty;
	        }
	    }

	    // ---------------- 5. TOTAL COST ----------------
	    double doctorFee = followup.getDoctor().getConsultationFee();
	    double totalAmount = doctorFee + medicineCost + labCost;

	    // ---------------- 6. PAYMENT ----------------
	    double paid = 0;
	    try {
	        paid = Double.parseDouble(allRequestParams.getOrDefault("payment.totalPaid", "0"));
	    } catch (NumberFormatException ignored) {}

	    FollowupCostEntity cost = new FollowupCostEntity();
	    cost.setAppointment(appointment);
	    cost.setTotalFee(totalAmount);
	    cost.setTotalPaid(paid);
	    cost.setRemainingAmount(totalAmount - paid);
	    cost.setPaymentType(allRequestParams.get("payment.paymentType"));

	    if (paid == 0) cost.setPaymentStatus("PENDING");
	    else if (paid >= totalAmount) cost.setPaymentStatus("PAID");
	    else cost.setPaymentStatus("PARTIAL");

	    appointmentCostRepo.save(cost);

	    // ---------------- 7. UPDATE FOLLOWUP STATUS ----------------
	    followup.setStatus("COMPLETED");
	    followupRepo.save(followup);

	    return "redirect:/Doctorhome";
	}

	// Utility method to convert request params to array
	private String[] requestParamToArray(Map<String, String> params, String keyPrefix) {
	    return params.entrySet().stream()
	            .filter(e -> e.getKey().startsWith(keyPrefix))
	            .map(Map.Entry::getValue)
	            .toArray(String[]::new);
	}

    // ================= VIEW FOLLOWUPS =================
    @GetMapping("/viewfollow")
    public String viewFollow(HttpSession session, Model model) {
        Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
        if (doctorId != null) {
            List<FollowupAppointmentEntity> appointments =
                    followupAppointmentRepo.findByDoctorDoctorId(doctorId);
            model.addAttribute("appointments", appointments);
        }
        return "viewdoctorFollow";
    }
    @GetMapping("viewallmyfollowsDetails")
    public String  viewfollowDetails(HttpSession session, Model model , Long followupAppointmentId) {
    	Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
        if (doctorId != null) {
            List<FollowupAppointmentEntity> appointments =
                    followupAppointmentRepo.findByDoctorDoctorId(doctorId);
            model.addAttribute("appointments", appointments);
            
            FollowupAppointmentEntity appointment = followupAppointmentRepo.findById(followupAppointmentId)
                    .orElse(null);
            

            if (appointment == null) {
                model.addAttribute("error", "Appointment not found");
                return "errorPage";
            }

            // Ensure doctor owns this appointment
            if (!appointment.getDoctor().getDoctorId().equals(doctorId)) {
                model.addAttribute("error", "Unauthorized access");
                return "errorPage";
            }
            PatientDetailseEntity patient = appointment.getPatient();
            DoctorEntity doctor = appointment.getDoctor(); // fetch doctor info
            
            model.addAttribute("appointment", appointment);
            model.addAttribute("patient", patient);
            model.addAttribute("doctor", doctor);
            List<FollowupPrescriptionEntity> prescriptions = followupMedicineRepo.findByFollowupAppointment(appointment);
            List<FollowuplabRequestEntity> tests = labRequestRepo.findByAppointment(appointment);

            model.addAttribute("appointment", appointment);
            model.addAttribute("patient", patient);
            model.addAttribute("doctor", doctor);
            model.addAttribute("prescriptions", prescriptions);
            model.addAttribute("tests", tests);

            
        }return "AllFollowupDetsails";
    	
    }
    @GetMapping("openFollowupForm")
    public String openFollowupForm(Long followupId, Model model) {

        if (followupId != null) {
            // Fetch the current follow-up by ID
            FollowupEntity currentFollowUp = followupRepo.findById(followupId)
                    .orElseThrow(() -> new RuntimeException("Follow-up not found"));

            // Get associated patient, doctor, and appointment info
            PatientDetailseEntity patient = currentFollowUp.getPatient();
            DoctorEntity doctor = currentFollowUp.getDoctor();
            AppointmentEntity appointment = currentFollowUp.getAppointment();

            // Add to model for JSP
            model.addAttribute("previousFollowup", currentFollowUp);
            model.addAttribute("patient", patient);
            model.addAttribute("doctor", doctor);
            model.addAttribute("appointment", appointment);

        } else {
            model.addAttribute("previousFollowups", Collections.emptyList());
        }

        return "FutherFollow";
    }

    
    @GetMapping("viewfollowpatientAppointment")
    public String follws(HttpSession session , Model model) {
    	Integer patientId = (Integer) session.getAttribute("patientID");
    
	    if (patientId == null) {
	        model.addAttribute("error", "Session expired! Please login again.");
	        return "Login";
	    }
	    List<FollowupAppointmentEntity> appointment =  followupAppointmentRepo.findByPatient_PatientId(patientId);
	    Map<Long, List<FollowupPrescriptionEntity>> prescriptionMap = new HashMap<>();
	    for (FollowupAppointmentEntity f : appointment) {
	        List<FollowupPrescriptionEntity> prescriptions =
	                followupMedicineRepo.findByFollowupAppointment_FollowupAppointmentId(f.getFollowupAppointmentId());
	        prescriptionMap.put(f.getFollowupAppointmentId(), prescriptions);
	    }
	    model.addAttribute("prescriptionMap", prescriptionMap);
	
	   
        model.addAttribute("appointment", appointment);
       


    	return "PatientmyFollow";
    }
    
    
    
    @GetMapping("viewFollowupResultdoctor")
	public String viewFollowupResult(Long labRequestId, Model model) {
	    // Fetch the follow-up request by ID
	    FollowuplabRequestEntity labRequest = labRequestRepo.findByFollowuplabRequestId(labRequestId);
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
  
    
    @PostMapping("nextsaveFollowUp")
    public String addfollow(FollowupEntity ents,Long appointmentId,Integer doctorId , Integer patientId) {
    	 AppointmentEntity appointment = appointmentRepo.findById(appointmentId).orElse(null);
    	    DoctorEntity doctor = doctorRepo.findById(doctorId).orElse(null);
    	    PatientDetailseEntity patient = patientRepo.findById(patientId).orElse(null);

    	    // 🔑 SET RELATIONSHIPS (this was missing)
    	    ents.setAppointment(appointment);
    	    ents.setDoctor(doctor);
    	    ents.setPatient(patient);
    	followupRepo.save(ents);
    	
    	return "redirect/:doctorhome";
    }


}
