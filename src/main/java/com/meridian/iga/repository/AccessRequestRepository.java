package com.meridian.iga.repository;

import com.meridian.iga.model.AccessRequest;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface AccessRequestRepository extends JpaRepository<AccessRequest, UUID> {

    List<AccessRequest> findByStatus(String status);

    List<AccessRequest> findByUserId(UUID userId);

    List<AccessRequest> findByRequestedBy(String requestedBy);

    List<AccessRequest> findByStatusOrderByRequestedAtDesc(String status);

    List<AccessRequest> findAllByOrderByRequestedAtDesc();
}
