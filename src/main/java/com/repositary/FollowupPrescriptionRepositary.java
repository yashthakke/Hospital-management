package com.repositary;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.FollowupAppointmentEntity;
import com.entity.FollowupPrescriptionEntity;

@Repository
public interface FollowupPrescriptionRepositary extends JpaRepository<FollowupPrescriptionEntity, Long> {

	List<FollowupPrescriptionEntity> findByFollowupAppointment_FollowupAppointmentId(Long followupAppointmentId);

	List<FollowupPrescriptionEntity> findByFollowupAppointment(FollowupAppointmentEntity appointment);

}
