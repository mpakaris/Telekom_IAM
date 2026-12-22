package com.meridian.iga.service;

import com.meridian.iga.exception.ResourceNotFoundException;
import com.meridian.iga.model.AccessRequest;
import com.meridian.iga.repository.AccessRequestRepository;
import com.meridian.iga.repository.RoleRepository;
import com.meridian.iga.repository.UserRepository;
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
public class AccessRequestService {

    private final AccessRequestRepository accessRequestRepository;
    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final RoleAssignmentService roleAssignmentService;

    @Transactional
    public AccessRequest createRequest(UUID userId, UUID roleId, String requestedBy, String justification) {
        userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + userId));
        roleRepository.findById(roleId)
                .orElseThrow(() -> new ResourceNotFoundException("Role not found: " + roleId));

        AccessRequest request = AccessRequest.builder()
                .userId(userId)
                .roleId(roleId)
                .status(AccessRequest.Status.PENDING.name())
                .requestedBy(requestedBy)
                .justification(justification)
                .build();

        AccessRequest saved = accessRequestRepository.save(request);
        log.info("Access request {} created by {} for user {} role {}", saved.getId(), requestedBy, userId, roleId);
        return saved;
    }

    @Transactional
    public AccessRequest approve(UUID requestId, String approvedBy) {
        AccessRequest request = getById(requestId);

        if (!AccessRequest.Status.PENDING.name().equals(request.getStatus())) {
            throw new IllegalStateException("Request " + requestId + " is not in PENDING state");
        }
        if (approvedBy.equals(request.getRequestedBy())) {
            throw new IllegalArgumentException("Approver must be different from the requester");
        }

        request.setStatus(AccessRequest.Status.APPROVED.name());
        request.setApprovedBy(approvedBy);
        request.setResolvedAt(Instant.now());

        roleAssignmentService.assignRole(request.getUserId(), request.getRoleId(), null, approvedBy);

        AccessRequest saved = accessRequestRepository.save(request);
        log.info("Access request {} approved by {}", requestId, approvedBy);
        return saved;
    }

    @Transactional
    public AccessRequest reject(UUID requestId, String rejectedBy, String reason) {
        AccessRequest request = getById(requestId);

        if (!AccessRequest.Status.PENDING.name().equals(request.getStatus())) {
            throw new IllegalStateException("Request " + requestId + " is not in PENDING state");
        }

        request.setStatus(AccessRequest.Status.REJECTED.name());
        request.setApprovedBy(rejectedBy);
        request.setRejectionReason(reason);
        request.setResolvedAt(Instant.now());

        AccessRequest saved = accessRequestRepository.save(request);
        log.info("Access request {} rejected by {}: {}", requestId, rejectedBy, reason);
        return saved;
    }

    public List<AccessRequest> getPendingRequests() {
        return accessRequestRepository.findByStatusOrderByRequestedAtDesc(AccessRequest.Status.PENDING.name());
    }

    public List<AccessRequest> getAllRequests() {
        return accessRequestRepository.findAll();
    }

    public AccessRequest getById(UUID id) {
        return accessRequestRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Access request not found: " + id));
    }
}
