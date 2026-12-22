package com.meridian.iga.dto;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class CreateUserRequest {

    @NotBlank
    private String username;

    @NotBlank
    @Email
    private String email;

    private String employeeId;

    @NotBlank
    private String firstName;

    @NotBlank
    private String lastName;

    private String sourceSystem;
}
