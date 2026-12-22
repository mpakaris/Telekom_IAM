package com.meridian.iga.repository;

import com.meridian.iga.model.RoleEntitlement;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.UUID;

@Repository
public interface RoleEntitlementRepository extends JpaRepository<RoleEntitlement, RoleEntitlement.RoleEntitlementId> {

    List<RoleEntitlement> findByIdRoleId(UUID roleId);
}
