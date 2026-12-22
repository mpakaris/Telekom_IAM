package com.meridian.iga.service;

import com.meridian.iga.exception.DuplicateAssignmentException;
import com.meridian.iga.exception.ResourceNotFoundException;
import com.meridian.iga.model.Role;
import com.meridian.iga.model.UserRole;
import com.meridian.iga.repository.RoleRepository;
import com.meridian.iga.repository.SodRuleRepository;
import com.meridian.iga.repository.UserRepository;
import com.meridian.iga.repository.UserRoleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class RoleAssignmentService {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final UserRoleRepository userRoleRepository;
    private final SodRuleRepository sodRuleRepository;

    @Transactional
    public void assignRole(UUID userId, UUID roleId, Instant expiresAt, String assignedBy) {
        userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + userId));

        Role role = roleRepository.findById(roleId)
                .orElseThrow(() -> new ResourceNotFoundException("Role not found: " + roleId));

        if (userRoleRepository.existsByIdUserIdAndIdRoleId(userId, roleId)) {
            throw new DuplicateAssignmentException(
                    "User " + userId + " already has role " + role.getName());
        }

        UserRole assignment = UserRole.builder()
                .id(new UserRole.UserRoleId(userId, roleId))
                .assignedAt(Instant.now())
                .expiresAt(expiresAt)
                .assignedBy(assignedBy)
                .build();

        userRoleRepository.save(assignment);
        log.info("Role {} assigned to user {} by {}", role.getName(), userId, assignedBy);
    }

    @Transactional
    public void revokeRole(UUID userId, UUID roleId) {
        UserRole.UserRoleId id = new UserRole.UserRoleId(userId, roleId);
        if (!userRoleRepository.existsById(id)) {
            throw new ResourceNotFoundException(
                    "Role assignment not found for user " + userId + " and role " + roleId);
        }
        userRoleRepository.deleteById(id);
        log.info("Role {} revoked from user {}", roleId, userId);
    }

    public boolean userHasRole(UUID userId, UUID roleId) {
        return userRoleRepository.existsByIdUserIdAndIdRoleId(userId, roleId);
    }

    public List<UserRole> getRolesForUser(UUID userId) {
        return userRoleRepository.findByIdUserId(userId);
    }

    public boolean wouldCauseSoDViolation(UUID userId, UUID roleId) {
        return false;
    }
}
