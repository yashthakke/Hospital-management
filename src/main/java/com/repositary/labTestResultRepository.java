package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.entity.LabTestResultEntity;

public interface labTestResultRepository extends JpaRepository<LabTestResultEntity, Long> {

	 List<LabTestResultEntity> findByLabRequest_Doctor_DoctorId(Integer doctorId);
}
