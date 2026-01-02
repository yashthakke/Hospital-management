package com.controller;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.apache.http.HttpStatus;
import org.aspectj.internal.lang.annotation.ajcDeclareAnnotation;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.server.ResponseStatusException;

import com.entity.AppointmentCostEntity;
import com.entity.AppointmentEntity;
import com.entity.DoctorEntity;
import com.entity.FollowupAppointmentEntity;
import com.entity.FollowupEntity;
import com.entity.FollowupPrescriptionEntity;
import com.entity.LabRequestEntity;
import com.entity.MedicineEntity;
import com.entity.PatientDetailseEntity;
import com.entity.ScheduleEntity;
import com.entity.TestEntity;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.repositary.AppointmentRepositary;
import com.repositary.DoctorRepository;
import com.repositary.DoctorScheduleRepository;
import com.repositary.FollowupAppointmentRepositary;
import com.repositary.FollowupPrescriptionRepositary;
import com.repositary.FollowupRepositary;
import com.repositary.MedicineRepositary;
import com.repositary.PatientRepository;
import com.repositary.TestRepositary;
import com.repositary.labTestResultRepository;

import jakarta.servlet.http.HttpSession;

@Controller
public class AppointmentController {
	@Autowired
	FollowupPrescriptionRepositary followmedRepo;
	@Autowired
	DoctorRepository doc;	
	
	@Autowired
	DoctorScheduleRepository schedules;
	@Autowired
	PatientRepository patientRepo;
	@Autowired
	labTestResultRepository labtest;
	
	
	@Autowired
	MedicineRepositary medRepo;
	@Autowired
	TestRepositary testrepo;
	@Autowired
	FollowupRepositary  followupRepo;
	
	@Autowired
	AppointmentRepositary appointmentRepositary;
	@GetMapping("bookappointment")
	public String addPatient(Model model) {
		List<DoctorEntity> doctor = doc.findAll();
		List<ScheduleEntity> schedul =schedules.findAll();
		model.addAttribute("doctorList",doctor);
		
		return "Appointment";
	}
	
	@PostMapping("/saveAppointment")
	public String saveAppointment(
	        @RequestParam Integer doctorId,
	        @RequestParam String requestDate,
	        @RequestParam String requestTime,
	        @RequestParam String reasonForVisit,
	        @RequestParam String visitType,
	        @RequestParam Boolean emergency,
	        AppointmentEntity appointmentEntity,
	        HttpSession session,
	        Model model) {

	    // 1. Fetch doctor
	    DoctorEntity doctor = doc.findById(doctorId)
	            .orElseThrow(() -> new RuntimeException("Doctor not found"));
	    appointmentEntity.setDoctor(doctor);

	    // 2. Fetch patient from session
	    Integer patientId = (Integer) session.getAttribute("patientID");
	    if (patientId == null) {
	        model.addAttribute("error", "Session expired! Please login again.");
	        return "Login";
	    }

	    PatientDetailseEntity patient = patientRepo.findById(patientId)
	            .orElseThrow(() -> new RuntimeException("Patient not found"));
	    appointmentEntity.setPatient(patient);

	    // 3. Convert Date + Time
	    appointmentEntity.setRequestDate(LocalDate.parse(requestDate));
	    appointmentEntity.setRequestTime(LocalTime.parse(requestTime));

	    // 4. Set reason & visit type
	    appointmentEntity.setReasonForVisit(reasonForVisit);
	    appointmentEntity.setVisitType(visitType);
	    appointmentEntity.setEmergency(emergency);

	    // 5. Save appointment
	    appointmentRepositary.save(appointmentEntity);

	    model.addAttribute("message", "Appointment booked successfully!");
	    return "PatientHome";
	}

//	@GetMapping("viewappointment")
//	public String viewAppointment(Model model, HttpSession session) {
//
//	    Integer patientId = (Integer) session.getAttribute("patientID");
//
//	    if (patientId == null) {
//	        model.addAttribute("error", "Session expired! Please login again.");
//	        return "Login";
//	    }
//
//	    PatientDetailseEntity patient = patientRepo.findById(patientId)
//	            .orElseThrow(() -> new RuntimeException("Patient not found"));
//	    Integer doctorId = (Integer) session.getAttribute("loggedDoctorId");
//
//	    List<AppointmentEntity> appointments = appoi.findByDoctor_DoctorId(doctorId);
//	    model.addAttribute("Appoint", appointments);
//
//		return "ViewMyAppointment";
//	}
	
	@GetMapping("/createAppointmentFromFollowup")
	public String createVisitFromFollowup(Model model, @RequestParam("followupId") Long followupId) {
	    FollowupEntity followup = followupRepo.findById(followupId)
	            .orElseThrow(() -> new RuntimeException("Followup not found"));

	    AppointmentEntity appointment = followup.getAppointment();
	    PatientDetailseEntity patient = appointment.getPatient();
	    double doctorFee = followup.getDoctor().getConsultationFee();

	    List<MedicineEntity> medicines = medRepo.findAll();
	    List<TestEntity> tests = testrepo.findAll();
	    List<AppointmentEntity> pastAppointments = appointmentRepositary.findByPatient(patient);

	    // Prepare readable medicine and test names for past appointments
	    for (AppointmentEntity past : pastAppointments) {
	        // Medicines
	        String medStr = "N/A";
	        if (past.getMedicineQuantitiesJson() != null && !past.getMedicineQuantitiesJson().isEmpty()) {
	            try {
	                Map<String, Integer> medMap = new ObjectMapper().readValue(past.getMedicineQuantitiesJson(), Map.class);
	                StringBuilder sb = new StringBuilder();
	                for (Map.Entry<String, Integer> entry : medMap.entrySet()) {
	                    if (sb.length() > 0) sb.append(", ");
	                    sb.append(entry.getKey()).append(" x").append(entry.getValue());
	                }
	                medStr = sb.toString();
	            } catch (Exception e) {
	                medStr = past.getMedicineQuantitiesJson();
	            }
	        }
	        past.setMedicineQuantitiesJson(medStr);

	        // Tests
	        String testStr = "N/A";
	        if (past.getSelectedTestIds() != null && !past.getSelectedTestIds().isEmpty()) {
	            StringBuilder sb = new StringBuilder();
	            String[] ids = past.getSelectedTestIds().split(",");
	            for (String idStr : ids) {
	                for (TestEntity t : tests) {
	                    if (t.getTestId().toString().equals(idStr.trim())) {
	                        if (sb.length() > 0) sb.append(", ");
	                        sb.append(t.getName());
	                        break; // stop inner loop once found
	                    }
	                }
	            }
	            if (sb.length() > 0) testStr = sb.toString();
	        }
	        past.setSelectedTestIds(testStr);
	    }

	    model.addAttribute("followup", followup);
	    model.addAttribute("appointment", appointment);
	    model.addAttribute("patient", patient);
	    model.addAttribute("doctorFee", doctorFee);
	    model.addAttribute("medicines", medicines);
	    model.addAttribute("tests", tests);
	    model.addAttribute("pastAppointments", pastAppointments);

	    return "FollowUpAppointment";
	}

	

}
