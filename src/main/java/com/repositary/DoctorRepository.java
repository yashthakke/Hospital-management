package com.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.DoctorEntity;
import com.entity.FollowupEntity;
import com.entity.PatientDetailseEntity;
import com.entity.UserEntity;

import jakarta.persistence.Entity;
@Repository
public interface DoctorRepository extends JpaRepository<DoctorEntity, Integer> {
	 DoctorEntity findByLoginUser(UserEntity user);

	 
	

}
