package com.meridian.iga.controller;

import com.meridian.iga.dto.UserDto;
import com.meridian.iga.model.*;
import com.meridian.iga.service.LdapConnectivityService;
import com.meridian.iga.repository.*;
import com.meridian.iga.service.UserService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/ui")
@RequiredArgsConstructor
public class UiController {

    private final UserRepository userRepository;
    private final RoleRepository roleRepository;
    private final EntitlementRepository entitlementRepository;
    private final RoleEntitlementRepository roleEntitlementRepository;
    private final AccessRequestRepository accessRequestRepository;
    private final SystemLogRepository systemLogRepository;
    private final ConnectivityCheckRepository connectivityCheckRepository;
    private final UserRoleRepository userRoleRepository;
    private final LocationRepository locationRepository;
    private final UserService userService;
    private final LdapConnectivityService ldapConnectivityService;

    @GetMapping({"", "/", "/dashboard"})
    public String dashboard(Model model) {
        long totalUsers  = userRepository.count();
        long activeUsers = userRepository.findByStatus(User.UserStatus.ACTIVE).size();
        long totalRoles  = roleRepository.count();
        long pending     = accessRequestRepository.findByStatus(AccessRequest.Status.PENDING.name()).size();
        List<SystemLog> errors = systemLogRepository.findByLevelOrderByEventTimeDesc("ERROR");

        model.addAttribute("totalUsers",      totalUsers);
        model.addAttribute("activeUsers",     activeUsers);
        model.addAttribute("totalRoles",      totalRoles);
        model.addAttribute("pendingRequests", pending);
        model.addAttribute("recentErrors",    errors);
        return "dashboard";
    }

    @GetMapping("/users")
    public String users(Model model) {
        List<UserDto> users = userRepository.findAll().stream()
                .map(UserDto::from)
                .toList();
        model.addAttribute("users", users);
        return "users";
    }

    @GetMapping("/users/{id}")
    public String userDetail(@PathVariable UUID id, Model model) {
        User user = userRepository.findById(id).orElse(null);
        if (user == null) {
            return "redirect:/ui/users";
        }
        List<UserRole> roleAssignments = userRoleRepository.findByIdUserId(id);
        List<Role> roles = roleAssignments.stream()
                .map(ur -> roleRepository.findById(ur.getId().getRoleId()).orElse(null))
                .filter(r -> r != null)
                .toList();
        model.addAttribute("user",  UserDto.from(user));
        model.addAttribute("roles", roles);
        return "user-detail";
    }

    @GetMapping("/roles")
    public String roles(Model model) {
        List<Role> allRoles = roleRepository.findAll();

        LinkedHashMap<Role, List<Entitlement>> roleEntitlements = new LinkedHashMap<>();
        for (Role role : allRoles) {
            List<UUID> entIds = roleEntitlementRepository.findByIdRoleId(role.getId()).stream()
                    .map(re -> re.getId().getEntitlementId())
                    .toList();
            List<Entitlement> ents = entitlementRepository.findAllById(entIds);
            roleEntitlements.put(role, ents);
        }

        model.addAttribute("roleEntitlements", roleEntitlements);
        return "roles";
    }

    @GetMapping("/access-requests")
    public String accessRequests(Model model) {
        List<AccessRequest> all = accessRequestRepository.findAllByOrderByRequestedAtDesc();
        long pendingCount = accessRequestRepository.findByStatus(
                AccessRequest.Status.PENDING.name()).size();

        java.util.Map<java.util.UUID, String> usernames = userRepository.findAll().stream()
                .collect(java.util.stream.Collectors.toMap(
                        com.meridian.iga.model.User::getId,
                        com.meridian.iga.model.User::getUsername));
        java.util.Map<java.util.UUID, String> roleNames = roleRepository.findAll().stream()
                .collect(java.util.stream.Collectors.toMap(
                        com.meridian.iga.model.Role::getId,
                        com.meridian.iga.model.Role::getName));

        List<com.meridian.iga.model.User> activeUsers = userRepository
                .findByStatus(com.meridian.iga.model.User.UserStatus.ACTIVE);
        List<com.meridian.iga.model.Role> roles = roleRepository.findAll();

        model.addAttribute("requests",     all);
        model.addAttribute("pendingCount", pendingCount);
        model.addAttribute("usernames",    usernames);
        model.addAttribute("roleNames",    roleNames);
        model.addAttribute("activeUsers",  activeUsers);
        model.addAttribute("roles",        roles);
        return "access-requests";
    }

    @GetMapping("/system-health")
    public String systemHealth(Model model) {
        List<ConnectivityCheck> checks = connectivityCheckRepository.findAll();
        long redCount   = checks.stream().filter(c -> "RED".equals(c.getStatus())).count();
        long greenCount = checks.stream().filter(c -> "GREEN".equals(c.getStatus())).count();

        List<UUID> userIds = checks.stream().map(ConnectivityCheck::getUserId).distinct().toList();
        Map<UUID, String> usernameMap = userRepository.findAllById(userIds)
                .stream()
                .collect(Collectors.toMap(User::getId, User::getUsername));

        Map<String, List<String>> ldapGroups = ldapConnectivityService.getGroupMemberships();

        model.addAttribute("checks",      checks);
        model.addAttribute("redCount",    redCount);
        model.addAttribute("greenCount",  greenCount);
        model.addAttribute("usernameMap", usernameMap);
        model.addAttribute("ldapGroups",  ldapGroups);
        return "system-health";
    }

    @GetMapping("/audit-log")
    public String auditLog(Model model) {
        List<SystemLog> logs = systemLogRepository.findTop50ByOrderByEventTimeDesc();
        long errorCount = logs.stream().filter(l -> "ERROR".equals(l.getLevel())).count();
        long warnCount  = logs.stream().filter(l -> "WARN".equals(l.getLevel())).count();
        model.addAttribute("logs",       logs);
        model.addAttribute("errorCount", errorCount);
        model.addAttribute("warnCount",  warnCount);
        return "audit-log";
    }

    @GetMapping("/advanced-reports")
    public String advancedReports(Model model) {
        model.addAttribute("message", "No data available");
        return "advanced-reports";
    }

    @GetMapping("/system-config")
    public String systemConfig(Model model) {
        model.addAttribute("status",  HttpStatus.FORBIDDEN.value());
        model.addAttribute("message", "403 Forbidden — System Configuration requires elevated privileges.");
        return "error/403";
    }

    @GetMapping("/legacy-import")
    public String legacyImport() {
        return "legacy-import";
    }

    @GetMapping("/relocate")
    public String relocate(Model model) {
        List<User> candidates  = userRepository.findByExitDateIsNotNull();
        List<Location> locations  = locationRepository.findAll();
        List<User> activeUsers = userRepository.findByStatus(User.UserStatus.ACTIVE);
        model.addAttribute("candidates",  candidates);
        model.addAttribute("locations",   locations);
        model.addAttribute("activeUsers", activeUsers);
        return "relocate";
    }

    @PostMapping("/relocate")
    public String processRelocation(
            @RequestParam UUID userId,
            @RequestParam UUID newLocationId,
            @RequestParam String requestedBy,
            Model model) {
        try {
            userService.relocateUser(userId, newLocationId, requestedBy);
            model.addAttribute("success", "Relocation processed successfully.");
        } catch (Exception e) {
            model.addAttribute("error", e.getMessage());
        }
        List<User> candidates  = userRepository.findByExitDateIsNotNull();
        List<Location> locations  = locationRepository.findAll();
        List<User> activeUsers = userRepository.findByStatus(User.UserStatus.ACTIVE);
        model.addAttribute("candidates",  candidates);
        model.addAttribute("locations",   locations);
        model.addAttribute("activeUsers", activeUsers);
        return "relocate";
    }
}
