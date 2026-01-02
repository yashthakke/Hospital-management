package com.repositary;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.DepartmentEntity;

@Repository
public interface DepartmentRepositary extends JpaRepository<DepartmentEntity, Integer> {
	

}
