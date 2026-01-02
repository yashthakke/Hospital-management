package com.repositary;

import java.util.Collection;
import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowuplabRequestEntity;
import com.entity.StaffDetailsEntity;
import com.entity.labFollowupTestResultEntity;

@Repository
public interface labFollowupTestResultRepositary extends JpaRepository<labFollowupTestResultEntity, Long> {

	List<labFollowupTestResultEntity> getResultsByLabRequest(FollowuplabRequestEntity labRequest);


}
