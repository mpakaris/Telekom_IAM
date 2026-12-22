package com.meridian.iga.service;

import com.meridian.iga.dto.AccountDto;
import com.meridian.iga.exception.ResourceNotFoundException;
import com.meridian.iga.model.Account;
import com.meridian.iga.repository.AccountRepository;
import com.meridian.iga.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class AccountService {

    private final AccountRepository accountRepository;
    private final UserRepository userRepository;

    public List<AccountDto> findAll() {
        return accountRepository.findAll().stream().map(AccountDto::from).toList();
    }

    public AccountDto findById(UUID id) {
        return accountRepository.findById(id)
                .map(AccountDto::from)
                .orElseThrow(() -> new ResourceNotFoundException("Account not found: " + id));
    }

    public List<AccountDto> findByUserId(UUID userId) {
        return accountRepository.findByUserId(userId).stream().map(AccountDto::from).toList();
    }

    public List<AccountDto> findOrphanedAccounts() {
        throw new UnsupportedOperationException("Not implemented yet");
    }

    @Transactional
    public AccountDto correlateAccount(UUID accountId, UUID userId) {
        Account account = accountRepository.findById(accountId)
                .orElseThrow(() -> new ResourceNotFoundException("Account not found: " + accountId));

        userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + userId));

        account.setUserId(userId);
        if (account.getStatus() == Account.AccountStatus.ORPHANED) {
            account.setStatus(Account.AccountStatus.ACTIVE);
        }

        Account saved = accountRepository.save(account);
        log.info("Correlated account {} to user {}", accountId, userId);
        return AccountDto.from(saved);
    }
}
