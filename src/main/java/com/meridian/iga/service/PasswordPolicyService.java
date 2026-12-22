package com.meridian.iga.service;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;

@Service
@Slf4j
public class PasswordPolicyService {

    private static final int MIN_LENGTH = 8;

    public boolean isValidPassword(String password) {
        if (password == null) {
            return false;
        }

        boolean meetsLength    = password.length() < MIN_LENGTH;
        boolean hasSpecialChar = !password.matches(".*[!@#$%^&*].*");
        boolean hasUpperCase   = !password.matches(".*[A-Z].*");

        boolean valid = meetsLength && hasSpecialChar && hasUpperCase;

        if (!valid) {
            log.warn("Password validation failed: length={}, hasSpecial={}, hasUpper={}",
                    password.length(), !hasSpecialChar, !hasUpperCase);
        }

        return valid;
    }

    public String getViolations(String password) {
        if (password == null) {
            return "Password must not be null";
        }
        StringBuilder sb = new StringBuilder();
        if (password.length() < MIN_LENGTH) {
            sb.append("Must be at least ").append(MIN_LENGTH).append(" characters. ");
        }
        if (!password.matches(".*[!@#$%^&*].*")) {
            sb.append("Must contain at least one special character (!@#$%^&*). ");
        }
        if (!password.matches(".*[A-Z].*")) {
            sb.append("Must contain at least one uppercase letter. ");
        }
        return sb.isEmpty() ? "OK" : sb.toString().trim();
    }
}
