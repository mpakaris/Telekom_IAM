package com.meridian.iga.repository;

import com.meridian.iga.model.Account;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Repository
public interface AccountRepository extends JpaRepository<Account, UUID> {

    List<Account> findByUserId(UUID userId);

    List<Account> findByStatus(Account.AccountStatus status);

    List<Account> findByApplicationId(UUID applicationId);

    Optional<Account> findBySourceSystemAndExternalId(String sourceSystem, String externalId);

    @Query("SELECT a FROM Account a WHERE a.userId IS NULL OR a.status = 'ORPHANED'")
    List<Account> findOrphanedAccounts();
}
