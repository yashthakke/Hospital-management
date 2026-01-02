package com.repositary;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import com.entity.DoctorEntity;
import com.entity.ScheduleEntity;
import com.entity.TestEntity;

public interface DoctorScheduleRepository extends JpaRepository<ScheduleEntity, Integer> {

    // Fetch schedules for a doctor using the correct property name
    List<ScheduleEntity> findByDoctor_DoctorId(Integer doctorId);

    // Optional: fetch all schedules for a doctor sorted by date
    List<ScheduleEntity> findByDoctorOrderByScheduleDateAsc(DoctorEntity doctor);

}
