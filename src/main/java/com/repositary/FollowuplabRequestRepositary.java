package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowupAppointmentEntity;
import com.entity.FollowuplabRequestEntity;
@Repository
public interface FollowuplabRequestRepositary extends JpaRepository<FollowuplabRequestEntity, Long>{

	 List<FollowuplabRequestEntity> findByAppointment(FollowupAppointmentEntity appointment);

	 FollowuplabRequestEntity findByFollowuplabRequestId(Long followuplabRequestId);
}
