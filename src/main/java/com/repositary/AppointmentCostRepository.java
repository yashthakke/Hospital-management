package com.repositary;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.entity.AppointmentCostEntity;

@Repository
public interface AppointmentCostRepository extends JpaRepository<AppointmentCostEntity, Long> {
    AppointmentCostEntity findByAppointmentAppointmentId(Long appointmentId);
}
