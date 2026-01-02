package com.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "lab_requests")
public class LabRequestEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long labRequestId;

    private String testIds; // "1,2,3"

    @ManyToOne
    @JoinColumn(name = "doctor_id")
    private DoctorEntity doctor;

    @ManyToOne 
    @JoinColumn(name = "patient_id")
    private PatientDetailseEntity patient;

    @OneToOne(mappedBy = "labRequest")
    private AppointmentEntity appointment;

    @Column(length = 20)
    private String status = "Pending";

    @Column(length = 500)
    private String statusRemark;

    // Getters & Setters
    public Long getLabRequestId() { return labRequestId; }
    public void setLabRequestId(Long labRequestId) { this.labRequestId = labRequestId; }

    public String getTestIds() { return testIds; }
    public void setTestIds(String testIds) { this.testIds = testIds; }

    public DoctorEntity getDoctor() { return doctor; }
    public void setDoctor(DoctorEntity doctor) { this.doctor = doctor; }

    public PatientDetailseEntity getPatient() { return patient; }
    public void setPatient(PatientDetailseEntity patient) { this.patient = patient; }

    public AppointmentEntity getAppointment() { return appointment; }
    public void setAppointment(AppointmentEntity appointment) { this.appointment = appointment; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getStatusRemark() { return statusRemark; }
    public void setStatusRemark(String statusRemark) { this.statusRemark = statusRemark; }
}
