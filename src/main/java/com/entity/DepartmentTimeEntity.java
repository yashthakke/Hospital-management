package com.entity;
import java.time.LocalDate;
import java.time.LocalTime;

import jakarta.persistence.*;
@Entity
@Table(name="departmentTime")
public class DepartmentTimeEntity {
	  @Id
	    @GeneratedValue(strategy = GenerationType.IDENTITY)
	    private Integer departmentScheduleId;
	  private LocalTime shiftStartTime; 
	    private LocalTime shiftEndTime;   
	    @ManyToOne
	    @JoinColumn(name = "department_id", nullable = false)
	    private DepartmentEntity dep;

	    private LocalDate weekStartDate;
	    
	    @ManyToOne(fetch = FetchType.LAZY)
	    @JoinColumn(name = "staff_id", nullable = false)
	    private StaffDetailsEntity staff;


		public Integer getDepartmentScheduleId() {
			return departmentScheduleId;
		}

		public void setDepartmentScheduleId(Integer departmentScheduleId) {
			this.departmentScheduleId = departmentScheduleId;
		}

		public LocalTime getShiftStartTime() {
			return shiftStartTime;
		}

		public void setShiftStartTime(LocalTime shiftStartTime) {
			this.shiftStartTime = shiftStartTime;
		}

		public LocalTime getShiftEndTime() {
			return shiftEndTime;
		}

		public void setShiftEndTime(LocalTime shiftEndTime) {
			this.shiftEndTime = shiftEndTime;
		}

		
		public DepartmentEntity getDep() {
			return dep;
		}

		public void setDep(DepartmentEntity dep) {
			this.dep = dep;
		}

		public LocalDate getWeekStartDate() {
			return weekStartDate;
		}

		public void setWeekStartDate(LocalDate weekStartDate) {
			this.weekStartDate = weekStartDate;
		}

		public StaffDetailsEntity getStaff() {
			return staff;
		}

		public void setStaff(StaffDetailsEntity staff) {
			this.staff = staff;
		}
	    
	    

}
