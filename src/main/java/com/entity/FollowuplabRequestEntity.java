package com.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "followup_lab_requests")
public class FollowuplabRequestEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long followuplabRequestId;

    @Column(length = 500)
    private String testIds;

    @ManyToOne
    @JoinColumn(name = "doctor_id")
    private DoctorEntity doctor;

    @ManyToOne
    @JoinColumn(name = "patient_id")
    private PatientDetailseEntity patient;

    @ManyToOne
    @JoinColumn(name = "followup_appointment_id", nullable = false)
    private FollowupAppointmentEntity appointment; // Relationship owner

    @Column(length = 20)
    private String status = "Pending";

    @Column(length = 500)
    private String statusRemark;

    // Getters & Setters
    public Long getFollowuplabRequestId() { return followuplabRequestId; }
    public void setFollowuplabRequestId(Long followuplabRequestId) { this. followuplabRequestId = followuplabRequestId; }

    public String getTestIds() { return testIds; }
    public void setTestIds(String testIds) { this.testIds = testIds; }

    public DoctorEntity getDoctor() { return doctor; }
    public void setDoctor(DoctorEntity doctor) { this.doctor = doctor; }

    public PatientDetailseEntity getPatient() { return patient; }
    public void setPatient(PatientDetailseEntity patient) { this.patient = patient; }

    public FollowupAppointmentEntity getAppointment() { return appointment; }
    public void setAppointment(FollowupAppointmentEntity appointment) { this.appointment = appointment; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getStatusRemark() { return statusRemark; }
    public void setStatusRemark(String statusRemark) { this.statusRemark = statusRemark; }
}
