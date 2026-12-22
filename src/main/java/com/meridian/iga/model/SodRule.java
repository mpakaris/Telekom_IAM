package com.meridian.iga.model;

import jakarta.persistence.*;
import lombok.*;
import org.hibernate.annotations.CreationTimestamp;

import java.time.Instant;
import java.util.UUID;

@Entity
@Table(name = "sod_rules")
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class SodRule {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "role_id_a", nullable = false)
    private UUID roleIdA;

    @Column(name = "role_id_b", nullable = false)
    private UUID roleIdB;

    private String description;

    @CreationTimestamp
    @Column(updatable = false)
    private Instant createdAt;
}
