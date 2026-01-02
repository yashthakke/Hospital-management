package com.entity;

import java.time.LocalDate;

import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "MedicineRestock")
public class MedicineRestockEntity {
	  @Id
	    @GeneratedValue
	    (strategy = GenerationType.IDENTITY)
	    private Long id;

	    @ManyToOne
	    @JoinColumn(name = "medicine_id", nullable = false)
	    private MedicineEntity medicine;

	    private Integer addedQuantity;

	    private LocalDate newExpiry;

	    private String reason; // e.g., "Stock replenished", "Expired replaced"

	    private LocalDate addedDate = LocalDate.now();
	    
	    private String status = "Pending";

		public Long getId() {
			return id;
		}

		public void setId(Long id) {
			this.id = id;
		}

		public MedicineEntity getMedicine() {
			return medicine;
		}

		public void setMedicine(MedicineEntity medicine) {
			this.medicine = medicine;
		}

		public Integer getAddedQuantity() {
			return addedQuantity;
		}

		public void setAddedQuantity(Integer addedQuantity) {
			this.addedQuantity = addedQuantity;
		}

		public LocalDate getNewExpiry() {
			return newExpiry;
		}

		public void setNewExpiry(LocalDate newExpiry) {
			this.newExpiry = newExpiry;
		}

		public String getReason() {
			return reason;
		}

		public void setReason(String reason) {
			this.reason = reason;
		}

		public LocalDate getAddedDate() {
			return addedDate;
		}

		public void setAddedDate(LocalDate addedDate) {
			this.addedDate = addedDate;
		}

		public String getStatus() {
			return status;
		}

		public void setStatus(String status) {
			this.status = status;
		}
	    
		
	    

}
