package com.entity;

import java.time.LocalDate;

import org.springframework.web.multipart.MultipartFile;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import jakarta.persistence.Transient;

@Entity
@Table(name="Medicine")

public class MedicineEntity {
	@Id
	 @GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long medicineId;
	
	 private String name;
	 
	 

	    @Column(length = 500)
	    private String description;

	    private Integer quantity;

	    private String genericName;

	    private String medicineType;

	    private LocalDate expiry;
	    // Price per unit
	    private Double pricePerUnit;


	    public Double getPricePerUnit() {
			return pricePerUnit;
		}

		public void setPricePerUnit(Double pricePerUnit) {
			this.pricePerUnit = pricePerUnit;
		}

		private Integer stockQuantity;
	    
	    private String imagePath;
	    @Transient
	    private MultipartFile imageFile;

	    @ManyToOne

	    @JoinColumn(name = "admin_id", nullable = false)
	    private AdminEntity admin;

		public Long getMedicineId() {
			return medicineId;
		}

		public void setMedicineId(Long medicineId) {
			this.medicineId = medicineId;
		}

		public String getName() {
			return name;
		}

		public void setName(String name) {
			this.name = name;
		}

		public String getDescription() {
			return description;
		}

		public void setDescription(String description) {
			this.description = description;
		}

		public Integer getQuantity() {
			return quantity;
		}

		public void setQuantity(Integer quantity) {
			this.quantity = quantity;
		}

		public String getGenericName() {
			return genericName;
		}

		public void setGenericName(String genericName) {
			this.genericName = genericName;
		}

		public String getMedicineType() {
			return medicineType;
		}

		public void setMedicineType(String medicineType) {
			this.medicineType = medicineType;
		}

		public LocalDate getExpiry() {
			return expiry;
		}

		public void setExpiry(LocalDate expiry) {
			this.expiry = expiry;
		}

	

		public Integer getStockQuantity() {
			return stockQuantity;
		}

		public void setStockQuantity(Integer stockQuantity) {
			this.stockQuantity = stockQuantity;
		}

		public String getImagePath() {
			return imagePath;
		}

		public void setImagePath(String imagePath) {
			this.imagePath = imagePath;
		}

		public MultipartFile getImageFile() {
			return imageFile;
		}

		public void setImageFile(MultipartFile imageFile) {
			this.imageFile = imageFile;
		}

		public AdminEntity getAdmin() {
			return admin;
		}

		public void setAdmin(AdminEntity admin) {
			this.admin = admin;
		}
	    
	    
}

