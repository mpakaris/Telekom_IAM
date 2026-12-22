package com.meridian.iga.controller;

import com.meridian.iga.model.SystemLog;
import com.meridian.iga.repository.SystemLogRepository;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/api/v1/system-logs")
@RequiredArgsConstructor
@Tag(name = "System Logs", description = "Machine-readable system audit log — all system events are written here")
public class SystemLogController {

    private final SystemLogRepository systemLogRepository;

    @GetMapping
    @Operation(summary = "Get system logs",
               description = "Returns the 50 most recent system log entries, ordered newest first")
    public List<SystemLog> getLogs() {
        return systemLogRepository.findTop50ByOrderByEventTimeDesc();
    }

    @GetMapping("/errors")
    @Operation(summary = "Get error logs only")
    public List<SystemLog> getErrors() {
        return systemLogRepository.findByLevelOrderByEventTimeDesc("ERROR");
    }

    @GetMapping("/warnings")
    @Operation(summary = "Get warning logs only")
    public List<SystemLog> getWarnings() {
        return systemLogRepository.findByLevelOrderByEventTimeDesc("WARN");
    }
}
