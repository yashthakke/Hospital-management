package com.entity;

import jakarta.persistence.*;
import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Set;

@Entity
@Table(name = "followup_prescriptions")
public class FollowupPrescriptionEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long prescriptionId;

    @ManyToOne
    @JoinColumn(name = "medicine_id", nullable = false)
    private MedicineEntity medicine;

    @ManyToOne
    @JoinColumn(name = "followup_appointment_id", nullable = false)
    private FollowupAppointmentEntity followupAppointment; // Relationship owner

    private Integer quantityPerDose;
    private Integer days;

    @ElementCollection
    @CollectionTable(
        name = "followup_prescription_dosage",
        joinColumns = @JoinColumn(name = "prescription_id")
    )
    @Column(name = "dosage_time")
    private Set<String> dosage;

    @Column(precision = 10, scale = 2)
    private BigDecimal unitPrice;

    private Boolean dispensed = false;

    @Column(length = 300)
    private String instructions;

    private LocalDateTime createdAt;

    @PrePersist
    void onCreate() {
        createdAt = LocalDateTime.now();
    }

    // Getters & Setters
    public Long getPrescriptionId() { return prescriptionId; }
    public void setPrescriptionId(Long prescriptionId) { this.prescriptionId = prescriptionId; }

    public MedicineEntity getMedicine() { return medicine; }
    public void setMedicine(MedicineEntity medicine) { this.medicine = medicine; }

    public FollowupAppointmentEntity getFollowupAppointment() { return followupAppointment; }
    public void setFollowupAppointment(FollowupAppointmentEntity followupAppointment) { this.followupAppointment = followupAppointment; }

    public Integer getQuantityPerDose() { return quantityPerDose; }
    public void setQuantityPerDose(Integer quantityPerDose) { this.quantityPerDose = quantityPerDose; }

    public Integer getDays() { return days; }
    public void setDays(Integer days) { this.days = days; }

    public Set<String> getDosage() { return dosage; }
    public void setDosage(Set<String> dosage) { this.dosage = dosage; }

    public BigDecimal getUnitPrice() { return unitPrice; }
    public void setUnitPrice(BigDecimal unitPrice) { this.unitPrice = unitPrice; }

    public Boolean getDispensed() { return dispensed; }
    public void setDispensed(Boolean dispensed) { this.dispensed = dispensed; }

    public String getInstructions() { return instructions; }
    public void setInstructions(String instructions) { this.instructions = instructions; }

    public LocalDateTime getCreatedAt() { return createdAt; }
    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
}

//
//package com.entity;
//
//import jakarta.persistence.*;
//import java.math.BigDecimal;
//import java.time.LocalDateTime;
//import java.util.Set;
//
//@Entity
//@Table(name = "followup_prescriptions")
//public class FollowupPrescriptionEntity {
//
//    @Id
//    @GeneratedValue(strategy = GenerationType.IDENTITY)
//    private Long prescriptionId;
//
//    @ManyToOne
//    @JoinColumn(name = "medicine_id", nullable = false)
//    private MedicineEntity medicine;
//
//    @ManyToOne
//    @JoinColumn(name = "followup_appointment_id", nullable = false)
//    private FollowupAppointmentEntity followupAppointment;
//
//    private Integer days; // Number of days medicine prescribed
//
//    @ElementCollection
//    @CollectionTable(
//        name = "followup_prescription_dosage",
//        joinColumns = @JoinColumn(name = "prescription_id")
//    )
//    @Column(name = "dosage_time")
//    @Enumerated(EnumType.STRING)
//    private Set<DosageTime> dosage; // Enum: MORNING, EVENING, NIGHT
//
//    private Integer quantityPerDose; // Auto-calculated per day based on selected dosages
//
//    @Column(precision = 10, scale = 2)
//    private BigDecimal unitPrice;
//
//    private Boolean dispensed = false;
//
//    @Column(length = 300)
//    private String instructions;
//
//    private LocalDateTime createdAt;
//
//    @PrePersist
//    void onCreate() {
//        createdAt = LocalDateTime.now();
//    }
//
//    // Getters and Setters
//
//    public Long getPrescriptionId() { return prescriptionId; }
//    public void setPrescriptionId(Long prescriptionId) { this.prescriptionId = prescriptionId; }
//
//    public MedicineEntity getMedicine() { return medicine; }
//    public void setMedicine(MedicineEntity medicine) { this.medicine = medicine; }
//
//    public FollowupAppointmentEntity getFollowupAppointment() { return followupAppointment; }
//    public void setFollowupAppointment(FollowupAppointmentEntity followupAppointment) { this.followupAppointment = followupAppointment; }
//
//    public Integer getDays() { return days; }
//    public void setDays(Integer days) { this.days = days; }
//
//    public Set<DosageTime> getDosage() { return dosage; }
//    public void setDosage(Set<DosageTime> dosage) { this.dosage = dosage; }
//
//    public Integer getQuantityPerDose() { return quantityPerDose; }
//    public void setQuantityPerDose(Integer quantityPerDose) { this.quantityPerDose = quantityPerDose; }
//
//    public BigDecimal getUnitPrice() { return unitPrice; }
//    public void setUnitPrice(BigDecimal unitPrice) { this.unitPrice = unitPrice; }
//
//    public Boolean getDispensed() { return dispensed; }
//    public void setDispensed(Boolean dispensed) { this.dispensed = dispensed; }
//
//    public String getInstructions() { return instructions; }
//    public void setInstructions(String instructions) { this.instructions = instructions; }
//
//    public LocalDateTime getCreatedAt() { return createdAt; }
//    public void setCreatedAt(LocalDateTime createdAt) { this.createdAt = createdAt; }
//}
