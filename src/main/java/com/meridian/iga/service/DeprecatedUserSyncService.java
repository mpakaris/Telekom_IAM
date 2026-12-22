package com.meridian.iga.service;

import com.meridian.iga.model.User;
import com.meridian.iga.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;

import java.util.List;

@Deprecated
@RequiredArgsConstructor
@Slf4j
public class DeprecatedUserSyncService {

    private final UserRepository userRepository;

    @Deprecated
    public List<User> syncFromSourceSystem(String sourceSystem) {
        log.warn("DeprecatedUserSyncService is deprecated. Use AggregationService instead.");
        return userRepository.findBySourceSystem(sourceSystem);
    }

    @Deprecated
    public void deactivateOrphanedUsers() {
        log.warn("DeprecatedUserSyncService is deprecated.");
        userRepository.findByStatus(User.UserStatus.INACTIVE)
                .forEach(u -> log.debug("Would deactivate: {}", u.getUsername()));
    }
}
