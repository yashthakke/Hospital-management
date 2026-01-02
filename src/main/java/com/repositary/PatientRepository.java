package com.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowupEntity;
import com.entity.PatientDetailseEntity;
import com.entity.UserEntity;

@Repository
public interface PatientRepository extends JpaRepository<PatientDetailseEntity, Integer> {

	PatientDetailseEntity findByLoginUser(UserEntity user);

	
	
	

}
