package com.meridian.iga.controller;

import com.meridian.iga.model.AccessRequest;
import com.meridian.iga.service.AccessRequestService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/access-requests")
@RequiredArgsConstructor
@Tag(name = "Access Requests", description = "Role assignment request lifecycle — PENDING → APPROVED / REJECTED")
public class AccessRequestController {

    private final AccessRequestService accessRequestService;

    @GetMapping
    @Operation(summary = "List all access requests")
    public List<AccessRequest> listAll() {
        return accessRequestService.getAllRequests();
    }

    @GetMapping("/pending")
    @Operation(summary = "List pending access requests",
               description = "Returns all requests waiting for approver action")
    public List<AccessRequest> listPending() {
        return accessRequestService.getPendingRequests();
    }

    @GetMapping("/{id}")
    @Operation(summary = "Get access request by ID")
    @ApiResponse(responseCode = "200", description = "Request found")
    @ApiResponse(responseCode = "404", description = "Request not found")
    public AccessRequest getById(@PathVariable UUID id) {
        return accessRequestService.getById(id);
    }

    @PostMapping
    @ResponseStatus(HttpStatus.CREATED)
    @Operation(summary = "Submit a new access request",
               description = "Creates a PENDING request for a user to receive a role")
    public AccessRequest createRequest(@RequestBody Map<String, String> body) {
        return accessRequestService.createRequest(
                UUID.fromString(body.get("userId")),
                UUID.fromString(body.get("roleId")),
                body.get("requestedBy"),
                body.get("justification")
        );
    }

    @PostMapping("/{id}/approve")
    @Operation(summary = "Approve an access request",
               description = "Approves the request and triggers the actual role assignment")
    @ApiResponse(responseCode = "200", description = "Request approved, role assigned")
    @ApiResponse(responseCode = "400", description = "Approver must differ from requester")
    public ResponseEntity<AccessRequest> approve(
            @PathVariable UUID id,
            @RequestParam String approvedBy) {
        return ResponseEntity.ok(accessRequestService.approve(id, approvedBy));
    }

    @PostMapping("/{id}/reject")
    @Operation(summary = "Reject an access request")
    @ApiResponse(responseCode = "200", description = "Request rejected")
    public ResponseEntity<AccessRequest> reject(
            @PathVariable UUID id,
            @RequestParam String rejectedBy,
            @RequestParam(required = false, defaultValue = "No reason provided") String reason) {
        return ResponseEntity.ok(accessRequestService.reject(id, rejectedBy, reason));
    }
}
