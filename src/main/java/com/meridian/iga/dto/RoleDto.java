package com.meridian.iga.dto;

import com.meridian.iga.model.Role;
import lombok.Builder;
import lombok.Data;

import java.time.Instant;
import java.util.UUID;

@Data
@Builder
public class RoleDto {

    private UUID id;
    private String name;
    private String description;
    private Role.RoleType type;
    private UUID ownerId;
    private boolean requiresApproval;
    private Instant createdAt;

    public static RoleDto from(Role role) {
        return RoleDto.builder()
                .id(role.getId())
                .name(role.getName())
                .description(role.getDescription())
                .type(role.getType())
                .ownerId(role.getOwnerId())
                .requiresApproval(role.isRequiresApproval())
                .createdAt(role.getCreatedAt())
                .build();
    }
}
