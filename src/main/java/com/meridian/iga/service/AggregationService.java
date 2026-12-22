package com.meridian.iga.service;

import com.meridian.iga.connector.AccountData;
import com.meridian.iga.connector.AggregationJob;
import com.meridian.iga.connector.SourceConnector;
import com.meridian.iga.model.Account;
import com.meridian.iga.repository.AccountRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Instant;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class AggregationService {

    private static final UUID HR_APP_ID = UUID.fromString("a0000000-0000-0000-0000-000000000001");

    private final AccountRepository accountRepository;

    @Transactional
    public AggregationJob runAggregation(SourceConnector connector) {
        log.info("Starting aggregation for connector: {}", connector.getConnectorName());
        AggregationJob job = AggregationJob.start(connector.getConnectorName());

        try {
            connector.testConnection();
            var accounts = connector.fetchAccounts();

            for (AccountData data : accounts) {
                upsertAccount(data);
            }

            job.setRecordsProcessed(accounts.size());
            job.finish();
            log.info("Aggregation complete: {} records from {}", accounts.size(), connector.getConnectorName());
        } catch (Exception e) {
            job.fail(e.getMessage());
            log.error("Aggregation failed for {}: {}", connector.getConnectorName(), e.getMessage());
        }

        return job;
    }

    private void upsertAccount(AccountData data) {
        accountRepository.findBySourceSystemAndExternalId(data.getSourceSystem(), data.getExternalId())
                .ifPresentOrElse(
                        existing -> {
                            existing.setStatus(Account.AccountStatus.valueOf(data.getStatus()));
                            existing.setLastAggregated(Instant.now());
                            accountRepository.save(existing);
                        },
                        () -> {
                            Account created = Account.builder()
                                    .username(data.getUsername())
                                    .applicationId(HR_APP_ID)
                                    .status(Account.AccountStatus.valueOf(data.getStatus()))
                                    .sourceSystem(data.getSourceSystem())
                                    .externalId(data.getExternalId())
                                    .lastAggregated(Instant.now())
                                    .build();
                            accountRepository.save(created);
                        }
                );
    }
}
