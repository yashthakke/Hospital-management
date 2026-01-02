package com.repositary;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;

import com.entity.AppointmentEntity;
import com.entity.DoctorEntity;
import com.entity.PatientDetailseEntity;
import com.entity.ScheduleEntity;

public interface AppointmentRepositary extends JpaRepository<AppointmentEntity, Long> {

	List<AppointmentEntity> findByPatient(PatientDetailseEntity patient);

//	List<AppointmentEntity> findByDoctor_DoctorId(Integer doctorId);
	  // Correct method for fetching appointments by doctor
    List<AppointmentEntity> findByDoctor_DoctorId(Integer doctorId);

	List<AppointmentEntity> findByDoctorDoctorId(Integer doctorId);
	Optional<AppointmentEntity> findById(Long id);


	
//	AppointmentEntity findById(Long  appointmentId);

	

}
