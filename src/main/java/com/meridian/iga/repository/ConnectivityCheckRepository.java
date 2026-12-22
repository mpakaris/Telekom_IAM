package com.meridian.iga.repository;

import com.meridian.iga.model.ConnectivityCheck;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface ConnectivityCheckRepository extends JpaRepository<ConnectivityCheck, UUID> {

    Optional<ConnectivityCheck> findByUserIdAndServiceName(UUID userId, String serviceName);

    List<ConnectivityCheck> findByUserId(UUID userId);

    List<ConnectivityCheck> findByStatus(String status);
}
