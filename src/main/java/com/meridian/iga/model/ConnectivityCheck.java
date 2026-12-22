package com.meridian.iga.model;

import jakarta.persistence.*;
import lombok.*;

import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "connectivity_checks",
       uniqueConstraints = @UniqueConstraint(columnNames = {"user_id", "service_name"}))
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class ConnectivityCheck {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "user_id", nullable = false)
    private UUID userId;

    @Column(name = "service_name", nullable = false, length = 50)
    private String serviceName;

    @Column(nullable = false, length = 10)
    private String status;

    @Column(columnDefinition = "TEXT")
    private String message;

    @Column(name = "last_checked")
    private Instant lastChecked;
}
