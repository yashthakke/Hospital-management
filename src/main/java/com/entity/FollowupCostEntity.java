package com.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "followup_cost_entity")
public class FollowupCostEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long costId;

    @OneToOne
    @JoinColumn(name = "followup_appointment_id", unique = true)
    private FollowupAppointmentEntity appointment; // Relationship owner

    private double totalFee;

    @Column(length = 20)
    private String paymentType;

    @Column(length = 20)
    private String paymentStatus = "Pending";

    private double totalPaid = 0;
    private double remainingAmount = 0;

    // Getters & Setters
    public Long getCostId() { return costId; }
    public void setCostId(Long costId) { this.costId = costId; }

    public FollowupAppointmentEntity getAppointment() { return appointment; }
    public void setAppointment(FollowupAppointmentEntity appointment) { this.appointment = appointment; }

    public double getTotalFee() { return totalFee; }
    public void setTotalFee(double totalFee) { this.totalFee = totalFee; }

    public String getPaymentType() { return paymentType; }
    public void setPaymentType(String paymentType) { this.paymentType = paymentType; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    public double getTotalPaid() { return totalPaid; }
    public void setTotalPaid(double totalPaid) { this.totalPaid = totalPaid; }

    public double getRemainingAmount() { return remainingAmount; }
    public void setRemainingAmount(double remainingAmount) { this.remainingAmount = remainingAmount; }
}
