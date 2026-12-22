package com.meridian.iga.dto;

import com.meridian.iga.model.Account;
import lombok.Builder;
import lombok.Data;

import java.time.Instant;
import java.util.UUID;

@Data
@Builder
public class AccountDto {

    private UUID id;
    private String username;
    private UUID userId;
    private UUID applicationId;
    private Account.AccountStatus status;
    private String sourceSystem;
    private String externalId;
    private Instant lastAggregated;
    private Instant createdAt;

    public static AccountDto from(Account account) {
        return AccountDto.builder()
                .id(account.getId())
                .username(account.getUsername())
                .userId(account.getUserId())
                .applicationId(account.getApplicationId())
                .status(account.getStatus())
                .sourceSystem(account.getSourceSystem())
                .externalId(account.getExternalId())
                .lastAggregated(account.getLastAggregated())
                .createdAt(account.getCreatedAt())
                .build();
    }
}
