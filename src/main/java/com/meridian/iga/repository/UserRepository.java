package com.meridian.iga.repository;

import com.meridian.iga.model.User;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface UserRepository extends JpaRepository<User, UUID> {

    Optional<User> findByEmail(String email);

    Optional<User> findByEmployeeId(String employeeId);

    Optional<User> findByUsername(String username);

    List<User> findBySourceSystem(String sourceSystem);

    List<User> findByStatus(User.UserStatus status);

    List<User> findByExitDateIsNotNull();

    Optional<User> findFirstByIsCeoTrue();

    Optional<User> findFirstByLocation_IdAndIsLocationHeadTrue(UUID locationId);
}
