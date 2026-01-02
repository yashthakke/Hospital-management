package com.repositary;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.DepartmentTimeEntity;
@Repository
public interface DepartmentTimeRepositary extends JpaRepository<DepartmentTimeEntity, Integer> {

}
