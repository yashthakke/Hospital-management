package com.entity;

import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;

@Entity
@Table(name = "DoctorSchedule")
public class ScheduleEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer scheduleId;

    @ManyToOne
    @JoinColumn(name = "doctor_id", nullable = false)
    private DoctorEntity doctor;  

    @Column(nullable = false)
    private String availableDay;

    @Column(nullable = false)
    private LocalTime startTime;
    
    @Column
    private LocalDate scheduleDate; // Date for the schedule

    @Column(nullable = false)
    private LocalTime endTime;

    @Column(nullable = false)
    private Integer maxPatients;

    @Column(nullable = false)
    private Boolean availableStatus;

    // ===== Getters & Setters =====
    public Integer getScheduleId() { return scheduleId; }
    public void setScheduleId(Integer scheduleId) { this.scheduleId = scheduleId; }

    public DoctorEntity getDoctor() { return doctor; }
    public void setDoctor(DoctorEntity doctor) { this.doctor = doctor; }

    public String getAvailableDay() { return availableDay; }
    public void setAvailableDay(String availableDay) { this.availableDay = availableDay; }

    public LocalTime getStartTime() { return startTime; }
    public void setStartTime(LocalTime startTime) { this.startTime = startTime; }

    public LocalTime getEndTime() { return endTime; }
    public void setEndTime(LocalTime endTime) { this.endTime = endTime; }

    public Integer getMaxPatients() { return maxPatients; }
    public void setMaxPatients(Integer maxPatients) { this.maxPatients = maxPatients; }

    public Boolean getAvailableStatus() { return availableStatus; }
    public void setAvailableStatus(Boolean availableStatus) { this.availableStatus = availableStatus; }

    public LocalDate getScheduleDate() { return scheduleDate; }
    public void setScheduleDate(LocalDate scheduleDate) { this.scheduleDate = scheduleDate; }

    // ===== PrePersist to automatically set availableDay =====
    @PrePersist
    public void prePersist() {
        if (this.scheduleDate != null && this.availableDay == null) {
            DayOfWeek dayOfWeek = this.scheduleDate.getDayOfWeek(); // MONDAY, TUESDAY...
            this.availableDay = dayOfWeek.toString();
        }
    }
}
