package com.meridian.iga.repository;

import com.meridian.iga.model.Application;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface ApplicationRepository extends JpaRepository<Application, UUID> {

    Optional<Application> findByName(String name);

    List<Application> findByType(Application.ApplicationType type);
}
