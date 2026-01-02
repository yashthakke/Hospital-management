package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.TestEntity;

@Repository
public interface TestRepositary extends JpaRepository<TestEntity,Long> {
	List<TestEntity> findAllById(Iterable<Long> ids);



}
