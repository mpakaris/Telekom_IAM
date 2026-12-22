package com.meridian.iga.repository;

import com.meridian.iga.model.UserRole;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface UserRoleRepository extends JpaRepository<UserRole, UserRole.UserRoleId> {

    List<UserRole> findByIdUserId(UUID userId);

    List<UserRole> findByIdRoleId(UUID roleId);

    Optional<UserRole> findByIdUserIdAndIdRoleId(UUID userId, UUID roleId);

    boolean existsByIdUserIdAndIdRoleId(UUID userId, UUID roleId);
}
