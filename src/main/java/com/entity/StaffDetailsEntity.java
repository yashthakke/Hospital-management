package com.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "StaffDetails")
public class StaffDetailsEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long staffId;

    @ManyToOne
    @JoinColumn(name = "department_id")
    private DepartmentEntity department;
    @OneToOne
    @JoinColumn(name = "user_id", nullable = false)
    private UserEntity loginUser;

    private String jobTitle;
    private String assignedDepartment;
    
 
    public String getShiftTiming() {
		return shiftTiming;
	}
	public void setShiftTiming(String shiftTiming) {
		this.shiftTiming = shiftTiming;
	}
	private String shiftTiming;

	
	public Long getStaffId() {
		return staffId;
	}
	public void setStaffId(Long staffId) {
		this.staffId = staffId;
	}
	public UserEntity getLoginUser() {
		return loginUser;
	}
	public void setLoginUser(UserEntity loginUser) {
		this.loginUser = loginUser;
	}
	public String getJobTitle() {
		return jobTitle;
	}
	public void setJobTitle(String jobTitle) {
		this.jobTitle = jobTitle;
	}
	public String getAssignedDepartment() {
		return assignedDepartment;
	}
	public void setAssignedDepartment(String assignedDepartment) {
		this.assignedDepartment = assignedDepartment;
	}
	public DepartmentEntity getDepartment() {
		return department;
	}
	public void setDepartment(DepartmentEntity department) {
		this.department = department;
	}
	
    
    

}
