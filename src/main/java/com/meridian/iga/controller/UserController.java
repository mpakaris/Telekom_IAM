package com.meridian.iga.controller;

import com.meridian.iga.dto.CreateUserRequest;
import com.meridian.iga.dto.UserDto;
import com.meridian.iga.model.User;
import com.meridian.iga.service.UserService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/users")
@RequiredArgsConstructor
@Tag(name = "Users", description = "Identity lifecycle management")
public class UserController {

    private final UserService userService;

    @GetMapping
    @Operation(summary = "List users", description = "Returns all users, optionally filtered by status or source system")
    @ApiResponse(responseCode = "200", description = "List of users")
    public List<UserDto> listUsers(
            @Parameter(description = "Filter by status") @RequestParam(required = false) User.UserStatus status,
            @Parameter(description = "Filter by source system") @RequestParam(required = false) String sourceSystem) {

        if (status != null) {
            return userService.findByStatus(status);
        }
        if (sourceSystem != null) {
            return userService.findBySourceSystem(sourceSystem);
        }
        return userService.findAll();
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get user by ID")
    @ApiResponse(responseCode = "200", description = "User found")
    @ApiResponse(responseCode = "404", description = "User not found")
    public UserDto getUser(@PathVariable UUID id) {
        return userService.findById(id);
    }

    @PostMapping
    @Operation(summary = "Create a new user")
    @ApiResponse(responseCode = "201", description = "User created")
    public ResponseEntity<UserDto> createUser(@Valid @RequestBody CreateUserRequest request) {
        UserDto created = userService.create(request);
        return ResponseEntity.status(HttpStatus.CREATED).body(created);
    }

    @PutMapping("/{id}/status")
    @Operation(summary = "Update user status")
    @ApiResponse(responseCode = "200", description = "Status updated")
    @ApiResponse(responseCode = "404", description = "User not found")
    public UserDto updateStatus(
            @PathVariable UUID id,
            @Parameter(description = "New status", required = true) @RequestParam User.UserStatus status) {
        return userService.updateStatus(id, status);
    }

    @GetMapping("/relocation-candidates")
    @Operation(summary = "List relocation candidates",
               description = "Returns all ACTIVE users who hold at least one location-scoped role and are therefore eligible for an office relocation.")
    @ApiResponse(responseCode = "200", description = "List of eligible users")
    public List<UserDto> getRelocationCandidates() {
        return userService.getRelocationCandidates().stream()
                .map(UserDto::from)
                .toList();
    }

    @PostMapping("/{id}/relocate")
    @Operation(summary = "Relocate user to a new office location",
               description = "Swaps all location-scoped roles to the equivalent roles at the new location and updates the user's location. The requestedBy user must belong to the HR department.")
    @ApiResponse(responseCode = "200", description = "Relocation processed")
    @ApiResponse(responseCode = "400", description = "Invalid request or user has no location")
    @ApiResponse(responseCode = "404", description = "User or location not found")
    public ResponseEntity<Void> relocateUser(
            @PathVariable UUID id,
            @Parameter(description = "Target location ID", required = true) @RequestParam UUID newLocationId,
            @Parameter(description = "Username of the HR staff member processing this relocation", required = true) @RequestParam String requestedBy) {
        userService.relocateUser(id, newLocationId, requestedBy);
        return ResponseEntity.ok().build();
    }
}
