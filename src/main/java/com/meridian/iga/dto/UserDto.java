package com.meridian.iga.dto;

import com.meridian.iga.model.User;
import lombok.Builder;
import lombok.Data;

import java.time.Instant;
import java.time.LocalDate;
import java.util.UUID;

@Data
@Builder
public class UserDto {

    private UUID id;
    private String username;
    private String email;
    private String employeeId;
    private String firstName;
    private String lastName;
    private User.UserStatus status;
    private String sourceSystem;
    private String department;
    private UUID locationId;
    private String locationName;
    private LocalDate exitDate;
    private Instant createdAt;
    private Instant updatedAt;

    public static UserDto from(User user) {
        return UserDto.builder()
                .id(user.getId())
                .username(user.getUsername())
                .email(user.getEmail())
                .employeeId(user.getEmployeeId())
                .firstName(user.getFirstName())
                .lastName(user.getLastName())
                .status(user.getStatus())
                .sourceSystem(user.getSourceSystem())
                .department(user.getDepartment())
                .locationId(user.getLocation() != null ? user.getLocation().getId() : null)
                .locationName(user.getLocation() != null ? user.getLocation().getName() : null)
                .exitDate(user.getExitDate())
                .createdAt(user.getCreatedAt())
                .updatedAt(user.getUpdatedAt())
                .build();
    }
}
