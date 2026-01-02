package com.repositary;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowupCostEntity;

@Repository
public interface FollowupCostRepositary extends JpaRepository<FollowupCostEntity, Long> {

	
	

}
