package com.meridian.iga.connector;

import lombok.Builder;
import lombok.Data;

import java.util.Map;

@Data
@Builder
public class AccountData {

    private String externalId;
    private String username;
    private String email;
    private String firstName;
    private String lastName;
    private String employeeId;
    private String status;
    private String sourceSystem;
    private Map<String, String> attributes;
}
