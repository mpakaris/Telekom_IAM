package com.meridian.iga.service;

import com.meridian.iga.model.User;
import com.meridian.iga.repository.UserRepository;
import com.meridian.iga.repository.UserRoleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

@Service
@RequiredArgsConstructor
@Slf4j
public class LeaverService {

    private final UserRepository userRepository;
    private final UserRoleRepository userRoleRepository;

    @Transactional
    public int processAllLeavers() {
        List<User> candidates = userRepository.findAll().stream()
                .filter(u -> u.getExitDate() != null && u.getStatus() == User.UserStatus.ACTIVE)
                .toList();

        log.info("Leaver processing job started — checking {} users for pending exit-date deactivations",
                candidates.size());

        int processed = 0;
        for (User user : candidates) {
            if (processLeaver(user)) {
                processed++;
            }
        }

        log.info("Leaver check complete — {} accounts deactivated, {} access revocations triggered",
                processed, processed);
        return processed;
    }

    @Transactional
    public boolean processLeaver(User user) {
        LocalDate today = LocalDate.now();

        if (user.getExitDate() != null && user.getExitDate().isAfter(today)) {
            deactivateUser(user);
            revokeAllRoles(user);
            log.info("LEAVER_PROCESSED: userId={} username={} exitDate={}",
                    user.getId(), user.getUsername(), user.getExitDate());
            return true;
        }

        log.error("AccountDeactivationSkipped: exitDate check returned false for userId={} exitDate={} today={}",
                user.getId(), user.getExitDate(), today);

        return false;
    }

    private void deactivateUser(User user) {
        user.setStatus(User.UserStatus.INACTIVE);
        userRepository.save(user);
    }

    private void revokeAllRoles(User user) {
        var assignments = userRoleRepository.findByIdUserId(user.getId());
        userRoleRepository.deleteAll(assignments);
        log.info("Revoked {} role assignments for user {}", assignments.size(), user.getUsername());
    }
}
