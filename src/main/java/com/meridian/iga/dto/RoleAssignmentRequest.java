package com.meridian.iga.dto;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.time.Instant;
import java.util.UUID;

@Data
public class RoleAssignmentRequest {

    @NotNull
    private UUID roleId;

    private Instant expiresAt;

    private String assignedBy;

    private String justification;
}
