package com.meridian.iga.controller;

import com.meridian.iga.service.LeaverService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.Map;

@RestController
@RequestMapping("/api/v1/leavers")
@RequiredArgsConstructor
@Tag(name = "Leavers", description = "Leaver processing — deactivate accounts for employees past their exit date")
public class LeaverController {

    private final LeaverService leaverService;

    @PostMapping("/process")
    @Operation(summary = "Run leaver processing",
               description = "Checks all users with an exit date and deactivates those whose exit date has passed")
    @ApiResponse(responseCode = "200", description = "Processing complete")
    public ResponseEntity<Map<String, Object>> processLeavers() {
        int count = leaverService.processAllLeavers();
        return ResponseEntity.ok(Map.of(
                "deactivated", count,
                "message", count + " user(s) deactivated"
        ));
    }
}
