package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.AdminEntity;
@Repository
public interface AdminRepositary extends JpaRepository<AdminEntity, Integer> {
	AdminEntity findByEmailAndPassword(String email , String password);

}
