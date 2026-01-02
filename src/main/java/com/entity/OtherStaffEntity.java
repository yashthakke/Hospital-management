package com.entity;

import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "nurse_details")
public class OtherStaffEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @OneToOne
    @JoinColumn(name = "user_id", nullable = false)
    private UserEntity loginUser;

    private String shiftTiming;
    private String department;
    private String qualification;
    private Integer experience;
    private String nurseId;
    private String languagesSpoken;

    private String gender;           // Options: Male, Female, Other, Prefer Not To Say
    private String specialization;   // Options: General Nurse, ICU Nurse, Pediatric Nurse, Surgical Nurse, Emergency Nurse, Psychiatric Nurse, OB/GYN Nurse, Cardiac Nurse, Nephrology Nurse, Orthopedic Nurse, Community Health Nurse, Anesthesia Assistant, Other

    @Column(name = "date_of_joining", nullable = false)
    private LocalDate dateOfJoining = LocalDate.now();

    private String emergencyContact;

    // =========================
    // Getters and Setters
    // =========================
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public UserEntity getLoginUser() { return loginUser; }
    public void setLoginUser(UserEntity loginUser) { this.loginUser = loginUser; }

    public String getShiftTiming() { return shiftTiming; }
    public void setShiftTiming(String shiftTiming) { this.shiftTiming = shiftTiming; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getQualification() { return qualification; }
    public void setQualification(String qualification) { this.qualification = qualification; }

    public Integer getExperience() { return experience; }
    public void setExperience(Integer experience) { this.experience = experience; }

    public String getNurseId() { return nurseId; }
    public void setNurseId(String nurseId) { this.nurseId = nurseId; }

    public String getLanguagesSpoken() { return languagesSpoken; }
    public void setLanguagesSpoken(String languagesSpoken) { this.languagesSpoken = languagesSpoken; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getSpecialization() { return specialization; }
    public void setSpecialization(String specialization) { this.specialization = specialization; }

    public LocalDate getDateOfJoining() { return dateOfJoining; }
    public void setDateOfJoining(LocalDate dateOfJoining) { this.dateOfJoining = dateOfJoining; }

    public String getEmergencyContact() { return emergencyContact; }
    public void setEmergencyContact(String emergencyContact) { this.emergencyContact = emergencyContact; }
}
