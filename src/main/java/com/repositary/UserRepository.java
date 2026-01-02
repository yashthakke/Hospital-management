package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.UserEntity;
import com.entity.UserEntity.Role;
import com.entity.UserEntity.Status;

@Repository
public interface UserRepository extends JpaRepository<UserEntity, Long> {

    // Find all users by role
    List<UserEntity> findByRole(Role role);

    // Login
    UserEntity findByEmailAndPassword(String email, String password);
    
    // Find all users by role and status
    List<UserEntity> findByRoleAndStatus(Role role, Status status);

   
}
