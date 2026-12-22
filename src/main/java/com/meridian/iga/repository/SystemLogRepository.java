package com.meridian.iga.repository;

import com.meridian.iga.model.SystemLog;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface SystemLogRepository extends JpaRepository<SystemLog, UUID> {

    List<SystemLog> findByLevelOrderByEventTimeDesc(String level);

    Page<SystemLog> findAllByOrderByEventTimeDesc(Pageable pageable);

    List<SystemLog> findTop50ByOrderByEventTimeDesc();
}
