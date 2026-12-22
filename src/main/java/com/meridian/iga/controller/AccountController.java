package com.meridian.iga.controller;

import com.meridian.iga.dto.AccountDto;
import com.meridian.iga.service.AccountService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.responses.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/accounts")
@RequiredArgsConstructor
@Tag(name = "Accounts", description = "Target system accounts and correlation")
public class AccountController {

    private final AccountService accountService;

    @GetMapping
    @Operation(summary = "List all accounts")
    @ApiResponse(responseCode = "200", description = "List of accounts")
    public List<AccountDto> listAccounts() {
        return accountService.findAll();
    }

    @GetMapping("/orphaned")
    @Operation(summary = "List orphaned accounts",
               description = "Returns accounts with no linked identity in the IGA. Candidates: implement findOrphanedAccounts() in AccountService first.")
    @ApiResponse(responseCode = "200", description = "List of orphaned accounts")
    @ApiResponse(responseCode = "501", description = "Not implemented yet")
    public List<AccountDto> listOrphanedAccounts() {
        return accountService.findOrphanedAccounts();
    }

    @PostMapping("/{id}/correlate")
    @Operation(summary = "Correlate an account to a user",
               description = "Links an orphaned account to an existing IGA identity")
    @ApiResponse(responseCode = "200", description = "Account correlated")
    @ApiResponse(responseCode = "404", description = "Account or user not found")
    public AccountDto correlateAccount(
            @PathVariable UUID id,
            @Parameter(description = "Target user ID", required = true) @RequestParam UUID userId) {
        return accountService.correlateAccount(id, userId);
    }
}
