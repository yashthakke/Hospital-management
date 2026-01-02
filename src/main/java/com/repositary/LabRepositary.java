package com.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.LabRequestEntity;


@Repository
public interface LabRepositary extends JpaRepository<LabRequestEntity,Long> {

	Optional<LabRequestEntity> findById(Long id);

	

}
