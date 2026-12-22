package com.meridian.iga.service;

import com.meridian.iga.dto.CreateUserRequest;
import com.meridian.iga.dto.UserDto;
import com.meridian.iga.exception.ResourceNotFoundException;
import com.meridian.iga.model.Location;
import com.meridian.iga.model.Role;
import com.meridian.iga.model.User;
import com.meridian.iga.model.UserRole;
import com.meridian.iga.repository.LocationRepository;
import com.meridian.iga.repository.RoleRepository;
import com.meridian.iga.repository.UserRepository;
import com.meridian.iga.repository.UserRoleRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
@Slf4j
public class UserService {

    private final UserRepository userRepository;
    private final LocationRepository locationRepository;
    private final RoleRepository roleRepository;
    private final UserRoleRepository userRoleRepository;
    private final RoleAssignmentService roleAssignmentService;

    public List<UserDto> findAll() {
        return userRepository.findAll().stream().map(UserDto::from).toList();
    }

    public UserDto findById(UUID id) {
        return userRepository.findById(id)
                .map(UserDto::from)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + id));
    }

    public List<UserDto> findByStatus(User.UserStatus status) {
        return userRepository.findByStatus(status).stream().map(UserDto::from).toList();
    }

    public List<UserDto> findBySourceSystem(String sourceSystem) {
        return userRepository.findBySourceSystem(sourceSystem).stream().map(UserDto::from).toList();
    }

    public UserDto findByEmail(String email) {
        return userRepository.findByEmail(email)
                .map(UserDto::from)
                .orElseThrow(() -> new ResourceNotFoundException("User not found with email: " + email));
    }

    public UserDto findByEmployeeId(String employeeId) {
        return userRepository.findByEmployeeId(employeeId)
                .map(UserDto::from)
                .orElseThrow(() -> new ResourceNotFoundException("User not found with employeeId: " + employeeId));
    }

    @Transactional
    public UserDto create(CreateUserRequest request) {
        User user = User.builder()
                .username(request.getUsername())
                .email(request.getEmail())
                .employeeId(request.getEmployeeId())
                .firstName(request.getFirstName())
                .lastName(request.getLastName())
                .status(User.UserStatus.ACTIVE)
                .sourceSystem(request.getSourceSystem() != null ? request.getSourceSystem() : "INTERNAL_APP")
                .build();

        User saved = userRepository.save(user);
        log.info("Created user {} ({})", saved.getUsername(), saved.getId());
        return UserDto.from(saved);
    }

    @Transactional
    public UserDto updateStatus(UUID id, User.UserStatus newStatus) {
        User user = userRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + id));

        user.setStatus(newStatus);
        User saved = userRepository.save(user);
        log.info("Updated user {} status to {}", saved.getUsername(), newStatus);
        return UserDto.from(saved);
    }

    public List<User> getRelocationCandidates() {
        return userRepository.findByStatus(User.UserStatus.ACTIVE).stream()
                .filter(user -> user.getLocation() != null)
                .filter(user -> userRoleRepository.findByIdUserId(user.getId()).stream()
                        .anyMatch(ur -> {
                            Role r = roleRepository.findById(ur.getId().getRoleId()).orElse(null);
                            return r != null && r.getLocation() != null;
                        }))
                .toList();
    }

    @Transactional
    public void relocateUser(UUID userId, UUID newLocationId, String requestedBy) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("User not found: " + userId));

        Location currentLocation = user.getLocation();
        if (currentLocation == null) {
            throw new IllegalArgumentException("User has no current location assigned");
        }

        Location newLocation = locationRepository.findById(newLocationId)
                .orElseThrow(() -> new ResourceNotFoundException("Location not found: " + newLocationId));

        String oldCode = currentLocation.getName().toUpperCase();
        String newCode = newLocation.getName().toUpperCase();

        List<UserRole> currentLocationRoles = userRoleRepository.findByIdUserId(userId).stream()
                .filter(ur -> {
                    Role r = roleRepository.findById(ur.getId().getRoleId()).orElse(null);
                    return r != null && r.getLocation() != null
                           && currentLocation.getId().equals(r.getLocation().getId());
                })
                .toList();

        user.setLocation(newLocation);

        for (UserRole ur : currentLocationRoles) {
            roleRepository.findById(ur.getId().getRoleId()).ifPresent(oldRole -> {
                String newRoleName = oldRole.getName().replace(oldCode, newCode);
                roleRepository.findByName(newRoleName).ifPresent(newRole ->
                        roleAssignmentService.assignRole(userId, newRole.getId(), null, requestedBy)
                );
            });
        }

        log.info("User {} relocated to {} by {}", userId, newLocation.getName(), requestedBy);
    }
}
