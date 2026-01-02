package com.repositary;

import org.springframework.data.jpa.repository.JpaRepository;

import com.entity.MedicineEntity;
import com.entity.MedicineRestockEntity;

public interface MedicineRestockRepositary extends JpaRepository<MedicineRestockEntity, Long> {

}
