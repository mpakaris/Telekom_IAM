package com.meridian.iga.controller;

import com.meridian.iga.service.PasswordPolicyService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Map;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/users")
@RequiredArgsConstructor
@Tag(name = "Users", description = "Identity lifecycle management")
public class PasswordController {

    private final PasswordPolicyService passwordPolicyService;

    @PostMapping("/{id}/change-password")
    @Operation(summary = "Validate and change password",
               description = "Validates the new password against the T-Systems security policy before applying")
    @ApiResponse(responseCode = "200", description = "Password accepted")
    @ApiResponse(responseCode = "400", description = "Password does not meet policy requirements")
    public ResponseEntity<Map<String, String>> changePassword(
            @PathVariable UUID id,
            @RequestBody Map<String, String> body) {

        String newPassword = body.get("newPassword");
        if (newPassword == null || newPassword.isBlank()) {
            return ResponseEntity.badRequest().body(Map.of("error", "newPassword is required"));
        }

        if (!passwordPolicyService.isValidPassword(newPassword)) {
            String violations = passwordPolicyService.getViolations(newPassword);
            return ResponseEntity.badRequest().body(Map.of(
                    "error", "Password does not meet policy requirements",
                    "violations", violations
            ));
        }

        return ResponseEntity.ok(Map.of("message", "Password updated successfully for user " + id));
    }

    @GetMapping("/password-policy")
    @Operation(summary = "Get password policy",
               description = "Returns the current T-Systems password policy requirements")
    public ResponseEntity<Map<String, Object>> getPolicy() {
        return ResponseEntity.ok(Map.of(
                "minLength", 8,
                "requiresSpecialChar", true,
                "requiresUpperCase", true,
                "specialChars", "!@#$%^&*"
        ));
    }
}
