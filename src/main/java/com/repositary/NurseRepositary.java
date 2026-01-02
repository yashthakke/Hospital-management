package com.repositary;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.OtherStaffEntity;

import jakarta.persistence.Entity;

@Repository
public interface NurseRepositary extends JpaRepository<OtherStaffEntity, Long> {


}
