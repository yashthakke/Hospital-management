package com.repositary;

import java.util.List;
import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowupAppointmentEntity;
import com.entity.FollowupEntity;
@Repository
public interface FollowupAppointmentRepositary extends JpaRepository<FollowupAppointmentEntity, Long> {


	List<FollowupAppointmentEntity> findByDoctorDoctorId(Integer doctorId);

	List<FollowupAppointmentEntity> findByPatient_PatientId(Integer patientId);


}
