package com.entity;
import jakarta.persistence.Entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;

import jakarta.persistence.Column;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity	
@Table(name = "FollowupAppointment")

public class FollowupAppointmentEntity {
	 @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Long followupAppointmentId;

	    @ManyToOne
	    @JoinColumn(name = "parent_appointment_id", nullable = false)
	    private AppointmentEntity parentAppointment;
	    
	    @ManyToOne
	    @JoinColumn(name = "doctor_id")
	    private DoctorEntity doctor;

	    @ManyToOne
	    @JoinColumn(name = "patient_id")
	    private PatientDetailseEntity patient;
	    
	    private LocalDate visitDate;
	    private LocalTime visitTime;

	    @Column(columnDefinition = "TEXT")
	    private String diagnosisNotes;

	    @Column(length = 20)
	    private String status = "SCHEDULED";

	    private Boolean emergency = false;

	    private LocalDateTime createdAt = LocalDateTime.now();
	    
	    @ManyToOne
	    @JoinColumn(name = "followup_id", nullable = false)
	    private FollowupEntity followup;

		public Long getFollowupAppointmentId() {
			return followupAppointmentId;
		}

		public void setFollowupAppointmentId(Long followupAppointmentId) {
			this.followupAppointmentId = followupAppointmentId;
		}

		public AppointmentEntity getParentAppointment() {
			return parentAppointment;
		}

		public void setParentAppointment(AppointmentEntity parentAppointment) {
			this.parentAppointment = parentAppointment;
		}

		public DoctorEntity getDoctor() {
			return doctor;
		}

		public void setDoctor(DoctorEntity doctor) {
			this.doctor = doctor;
		}

		public PatientDetailseEntity getPatient() {
			return patient;
		}

		public void setPatient(PatientDetailseEntity patient) {
			this.patient = patient;
		}

		public LocalDate getVisitDate() {
			return visitDate;
		}

		public void setVisitDate(LocalDate visitDate) {
			this.visitDate = visitDate;
		}

		public LocalTime getVisitTime() {
			return visitTime;
		}

		public void setVisitTime(LocalTime visitTime) {
			this.visitTime = visitTime;
		}

		public String getDiagnosisNotes() {
			return diagnosisNotes;
		}

		public void setDiagnosisNotes(String diagnosisNotes) {
			this.diagnosisNotes = diagnosisNotes;
		}

		public String getStatus() {
			return status;
		}

		public void setStatus(String status) {
			this.status = status;
		}

		public Boolean getEmergency() {
			return emergency;
		}

		public void setEmergency(Boolean emergency) {
			this.emergency = emergency;
		}

		public LocalDateTime getCreatedAt() {
			return createdAt;
		}

		public void setCreatedAt(LocalDateTime createdAt) {
			this.createdAt = createdAt;
		}

		public FollowupEntity getFollowup() {
			return followup;
		}

		public void setFollowup(FollowupEntity followup) {
			this.followup = followup;
		}
	    
	    
	    
	    
}
