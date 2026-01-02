package com.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import jakarta.persistence.*;

@Entity
@Table(name = "appointments")
public class AppointmentEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long appointmentId;

    // -------------------- RELATIONS ---------------------
    @ManyToOne
    @JoinColumn(name = "doctor_id")
    private DoctorEntity doctor;

    @ManyToOne
    @JoinColumn(name = "patient_id")
    private PatientDetailseEntity patient;

    @OneToOne
    @JoinColumn(name = "lab_request_id")  
    private LabRequestEntity labRequest;

    // -------------------- STATUS ---------------------
    @Column(length = 20)
    private String status = "Pending";

    private LocalDateTime createdAt = LocalDateTime.now();

    // -------------------- PATIENT FIELDS ---------------------
    private LocalDate requestDate;
    private LocalTime requestTime;
    private String reasonForVisit;
    private String visitType;
    private Boolean emergency;

    // -------------------- DOCTOR FIELDS ---------------------
    private String diagnosisNotes;

    @Column(columnDefinition = "TEXT")
    private String medicineQuantitiesJson;

    private String selectedTestIds;

    public Long getAppointmentId() { return appointmentId; }
    public void setAppointmentId(Long appointmentId) { this.appointmentId = appointmentId; }

    public DoctorEntity getDoctor() { return doctor; }
    public void setDoctor(DoctorEntity doctor) { this.doctor = doctor; }

    public PatientDetailseEntity getPatient() { return patient; }
    public void setPatient(PatientDetailseEntity patient) { this.patient = patient; }

    public LabRequestEntity getLabRequest() { return labRequest; }
    public void setLabRequest(LabRequestEntity labRequest) { this.labRequest = labRequest; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }

    public LocalDate getRequestDate() { return requestDate; }
    public void setRequestDate(LocalDate requestDate) { this.requestDate = requestDate; }

    public LocalTime getRequestTime() { return requestTime; }
    public void setRequestTime(LocalTime requestTime) { this.requestTime = requestTime; }

    public String getReasonForVisit() { return reasonForVisit; }
    public void setReasonForVisit(String reasonForVisit) { this.reasonForVisit = reasonForVisit; }

    public String getVisitType() { return visitType; }
    public void setVisitType(String visitType) { this.visitType = visitType; }

    public Boolean getEmergency() { return emergency; }
    public void setEmergency(Boolean emergency) { this.emergency = emergency; }

    public String getDiagnosisNotes() { return diagnosisNotes; }
    public void setDiagnosisNotes(String diagnosisNotes) { this.diagnosisNotes = diagnosisNotes; }

    public String getMedicineQuantitiesJson() { return medicineQuantitiesJson; }
    public void setMedicineQuantitiesJson(String medicineQuantitiesJson) { this.medicineQuantitiesJson = medicineQuantitiesJson; }

    public String getSelectedTestIds() { return selectedTestIds; }
    public void setSelectedTestIds(String selectedTestIds) { this.selectedTestIds = selectedTestIds; }
}
