package com.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.StaffDetailsEntity;
import com.entity.UserEntity;

import jakarta.persistence.Entity;
@Repository
public interface StaffDetailsRepository extends JpaRepository<StaffDetailsEntity, Long> {

	StaffDetailsEntity findByLoginUser(UserEntity user);

	 
}
