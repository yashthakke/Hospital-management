package com.entity;

import java.time.LocalDateTime;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;

@Entity
@Table(name = "labFollowupTestResult")

public class labFollowupTestResultEntity {
	

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long followupResultId;
    
    @ManyToOne
    @JoinColumn(name = "Followup_labRequest", nullable = false)
    private FollowuplabRequestEntity labRequest;
    @ManyToOne
    @JoinColumn(name = "test_id", nullable = false)
    private TestEntity test;

    // Result values
    @Column(nullable = false)
    private String resultValue;

    private String unit;
    private String normalRange;

    @Column(length = 10)
    private String abnormalFlag; 
   
    private String resultPdfPath;

    // Remarks
    @Column(length = 500)
    private String technicianRemarks;

    @Column(length = 500)
    private String internalNotes;

    @ManyToOne
    @JoinColumn(name = "lab_staff_id")
    private StaffDetailsEntity labStaff;

    private Boolean verified = false;
    private LocalDateTime verifiedAt;

    @Column(length = 20)
    private String status = "PENDING"; 

    private LocalDateTime resultDate = LocalDateTime.now();

	public Long getFollowupResultId() {
		return followupResultId;
	}

	public void setFollowupResultId(Long followupResultId) {
		this.followupResultId = followupResultId;
	}

	public FollowuplabRequestEntity getLabRequest() {
		return labRequest;
	}

	public void setLabRequest(FollowuplabRequestEntity labRequest) {
		this.labRequest = labRequest;
	}

	public TestEntity getTest() {
		return test;
	}

	public void setTest(TestEntity test) {
		this.test = test;
	}

	public String getResultValue() {
		return resultValue;
	}

	public void setResultValue(String resultValue) {
		this.resultValue = resultValue;
	}

	public String getUnit() {
		return unit;
	}

	public void setUnit(String unit) {
		this.unit = unit;
	}

	public String getNormalRange() {
		return normalRange;
	}

	public void setNormalRange(String normalRange) {
		this.normalRange = normalRange;
	}

	public String getAbnormalFlag() {
		return abnormalFlag;
	}

	public void setAbnormalFlag(String abnormalFlag) {
		this.abnormalFlag = abnormalFlag;
	}

	public String getResultPdfPath() {
		return resultPdfPath;
	}

	public void setResultPdfPath(String resultPdfPath) {
		this.resultPdfPath = resultPdfPath;
	}

	public String getTechnicianRemarks() {
		return technicianRemarks;
	}

	public void setTechnicianRemarks(String technicianRemarks) {
		this.technicianRemarks = technicianRemarks;
	}

	public String getInternalNotes() {
		return internalNotes;
	}

	public void setInternalNotes(String internalNotes) {
		this.internalNotes = internalNotes;
	}

	public StaffDetailsEntity getLabStaff() {
		return labStaff;
	}

	public void setLabStaff(StaffDetailsEntity labStaff) {
		this.labStaff = labStaff;
	}

	public Boolean getVerified() {
		return verified;
	}

	public void setVerified(Boolean verified) {
		this.verified = verified;
	}

	public LocalDateTime getVerifiedAt() {
		return verifiedAt;
	}

	public void setVerifiedAt(LocalDateTime verifiedAt) {
		this.verifiedAt = verifiedAt;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public LocalDateTime getResultDate() {
		return resultDate;
	}

	public void setResultDate(LocalDateTime resultDate) {
		this.resultDate = resultDate;
	}
    

}
