package com.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "appointment_costs")
public class AppointmentCostEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long costId;

    @OneToOne
    @JoinColumn(name = "appointment_id", unique = true)
    private AppointmentEntity appointment;

    private double totalFee;

    @Column(length = 20)
    private String paymentType;  

    @Column(length = 20)
    private String paymentStatus = "Pending";
    private double totalPaid = 0;  // Amount already paid
    private double remainingAmount = 0;
    

    public double getTotalPaid() {
		return totalPaid;
	}
	public void setTotalPaid(double totalPaid) {
		this.totalPaid = totalPaid;
	}
	public double getRemainingAmount() {
		return remainingAmount;
	}
	public void setRemainingAmount(double remainingAmount) {
		this.remainingAmount = remainingAmount;
	}
	// -------------------- GETTERS & SETTERS --------------------
    public Long getCostId() { return costId; }
    public void setCostId(Long costId) { this.costId = costId; }

    public AppointmentEntity getAppointment() { return appointment; }
    public void setAppointment(AppointmentEntity appointment) { this.appointment = appointment; }

    public double getTotalFee() { return totalFee; }
    public void setTotalFee(double totalFee) { this.totalFee = totalFee; }

    public String getPaymentType() { return paymentType; }
    public void setPaymentType(String paymentType) { this.paymentType = paymentType; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }
}
