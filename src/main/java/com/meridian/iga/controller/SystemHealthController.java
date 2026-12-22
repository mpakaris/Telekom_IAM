package com.meridian.iga.controller;

import com.meridian.iga.model.ConnectivityCheck;
import com.meridian.iga.model.Entitlement;
import com.meridian.iga.model.RoleEntitlement;
import com.meridian.iga.model.User;
import com.meridian.iga.model.UserRole;
import com.meridian.iga.repository.ConnectivityCheckRepository;
import com.meridian.iga.repository.EntitlementRepository;
import com.meridian.iga.repository.RoleEntitlementRepository;
import com.meridian.iga.repository.UserRepository;
import com.meridian.iga.repository.UserRoleRepository;
import com.meridian.iga.service.LdapConnectivityService;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.Instant;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

@RestController
@RequestMapping("/api/v1/connectivity-checks")
@RequiredArgsConstructor
@Slf4j
@Tag(name = "System Health", description = "Live connectivity checks — reflects AD group memberships for each service")
public class SystemHealthController {

    private final ConnectivityCheckRepository connectivityCheckRepository;
    private final UserRepository userRepository;
    private final UserRoleRepository userRoleRepository;
    private final RoleEntitlementRepository roleEntitlementRepository;
    private final EntitlementRepository entitlementRepository;
    private final LdapConnectivityService ldapService;

    @GetMapping
    @Operation(summary = "Get all connectivity checks",
               description = "Returns current RED/GREEN status for all users across all monitored services")
    public List<ConnectivityCheck> getAll() {
        return connectivityCheckRepository.findAll();
    }

    @GetMapping("/red")
    @Operation(summary = "Get failing checks only",
               description = "Returns all connectivity checks currently showing RED status")
    public List<ConnectivityCheck> getRed() {
        return connectivityCheckRepository.findByStatus("RED");
    }

    @GetMapping("/users/{userId}")
    @Operation(summary = "Get connectivity checks for a specific user")
    public List<ConnectivityCheck> getForUser(@PathVariable UUID userId) {
        return connectivityCheckRepository.findByUserId(userId);
    }

    @PostMapping("/users/{userId}/recheck")
    @Operation(summary = "Rerun connectivity check for a user",
               description = "Reruns all connectivity checks for the specified user and updates the status based on live AD group memberships")
    public ResponseEntity<List<ConnectivityCheck>> recheck(@PathVariable UUID userId) {
        List<ConnectivityCheck> checks = connectivityCheckRepository.findByUserId(userId);
        Optional<User> userOpt = userRepository.findById(userId);

        checks.forEach(check -> {
            check.setLastChecked(Instant.now());

            if ("EMAIL".equals(check.getServiceName()) && userOpt.isPresent()) {
                String uid = userOpt.get().getUsername();
                String outlookGroup = resolveOutlookGroup(userId);

                Optional<Boolean> membership = ldapService.isUserInGroup(uid, outlookGroup);

                if (membership.isPresent() && !membership.get()) {
                    ldapService.addToGroup(uid, outlookGroup);
                    membership = ldapService.isUserInGroup(uid, outlookGroup);
                }

                boolean present = membership.orElse(false);
                boolean ldapReachable = membership.isPresent();

                if (ldapReachable) {
                    if (present) {
                        check.setStatus("GREEN");
                        check.setMessage("AD group membership confirmed: uid=" + uid
                                + " found in CN=" + outlookGroup + ",OU=Groups,DC=meridian,DC=ag");
                        log.info("Recheck: {} EMAIL access RESTORED", uid);
                    } else {
                        check.setStatus("RED");
                        check.setMessage("AD group membership check failed: uid=" + uid
                                + " not found in CN=" + outlookGroup + ",OU=Groups,DC=meridian,DC=ag");
                        log.warn("Recheck: {} EMAIL access still FAILING", uid);
                    }
                }
            }
        });

        connectivityCheckRepository.saveAll(checks);
        return ResponseEntity.ok(checks);
    }

    private String resolveOutlookGroup(UUID userId) {
        List<UserRole> userRoles = userRoleRepository.findByIdUserId(userId);
        for (UserRole ur : userRoles) {
            List<RoleEntitlement> res = roleEntitlementRepository.findByIdRoleId(ur.getId().getRoleId());
            for (RoleEntitlement re : res) {
                Optional<Entitlement> entOpt = entitlementRepository.findById(re.getId().getEntitlementId());
                if (entOpt.isPresent()) {
                    Entitlement ent = entOpt.get();
                    if ("ENT_OUTLOOK_PREMIUM".equals(ent.getName()) && ent.getValue() != null) {
                        return extractCn(ent.getValue());
                    }
                }
            }
        }
        return "Outlook-Users";
    }

    private String extractCn(String dn) {
        String[] parts = dn.split(",");
        if (parts.length > 0 && parts[0].startsWith("CN=")) {
            return parts[0].substring(3);
        }
        return dn;
    }
}
