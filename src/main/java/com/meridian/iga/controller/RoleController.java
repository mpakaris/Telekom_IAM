package com.meridian.iga.controller;

import com.meridian.iga.dto.RoleAssignmentRequest;
import com.meridian.iga.dto.RoleDto;
import com.meridian.iga.repository.RoleRepository;
import com.meridian.iga.service.RoleAssignmentService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1")
@RequiredArgsConstructor
@Tag(name = "Roles", description = "Role catalogue and assignments")
public class RoleController {

    private final RoleRepository roleRepository;
    private final RoleAssignmentService roleAssignmentService;

    @GetMapping("/roles")
    @Operation(summary = "List all roles")
    @ApiResponse(responseCode = "200", description = "Role catalogue")
    public List<RoleDto> listRoles() {
        return roleRepository.findAll().stream().map(RoleDto::from).toList();
    }

    @PostMapping("/users/{userId}/roles")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Assign a role to a user")
    @ApiResponse(responseCode = "204", description = "Role assigned")
    @ApiResponse(responseCode = "404", description = "User or role not found")
    @ApiResponse(responseCode = "409", description = "Duplicate assignment or SoD violation")
    public void assignRole(@PathVariable UUID userId, @Valid @RequestBody RoleAssignmentRequest request) {
        roleAssignmentService.assignRole(
                userId,
                request.getRoleId(),
                request.getExpiresAt(),
                request.getAssignedBy());
    }

    @DeleteMapping("/users/{userId}/roles/{roleId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Revoke a role from a user")
    @ApiResponse(responseCode = "204", description = "Role revoked")
    @ApiResponse(responseCode = "404", description = "Assignment not found")
    public void revokeRole(@PathVariable UUID userId, @PathVariable UUID roleId) {
        roleAssignmentService.revokeRole(userId, roleId);
    }
}
