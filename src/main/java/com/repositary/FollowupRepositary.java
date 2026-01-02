package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowupEntity;

@Repository
public interface FollowupRepositary extends JpaRepository<FollowupEntity, Long> {

	List<FollowupEntity> findByDoctorDoctorId(Integer doctorId);

    List<FollowupEntity> findByPatient_PatientId(Integer patientId);

    List<FollowupEntity> findByPatient_PatientIdAndStatusNot(Integer patientId, String status);

	List<FollowupEntity> findByDoctorDoctorIdAndStatus(Integer doctorId, String status);
}
