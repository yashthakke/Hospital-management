package com.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.StaffDetailsEntity;
import com.entity.UserEntity;

@Repository
public interface OtherstaffRepo extends JpaRepository<StaffDetailsEntity, Long> {

    Optional<StaffDetailsEntity> findByLoginUser(UserEntity user);

	
	

}
