package com.meridian.iga.repository;

import com.meridian.iga.model.Entitlement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface EntitlementRepository extends JpaRepository<Entitlement, UUID> {

    Optional<Entitlement> findByName(String name);

    List<Entitlement> findByApplicationId(UUID applicationId);
}
