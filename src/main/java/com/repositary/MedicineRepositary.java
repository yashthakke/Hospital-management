package com.repositary;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.entity.MedicineEntity;
@Repository
public interface MedicineRepositary extends JpaRepository<MedicineEntity,Long > {

}
