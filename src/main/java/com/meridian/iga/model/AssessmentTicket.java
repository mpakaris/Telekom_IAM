package com.meridian.iga.model;

import jakarta.persistence.*;
import java.util.UUID;

@Entity
@Table(name = "assessment_tickets")
public class AssessmentTicket {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(name = "ticket_number", nullable = false, unique = true)
    private String ticketNumber;

    @Column(name = "display_name", nullable = false)
    private String displayName;

    @Column(name = "encrypted_payload", nullable = false, columnDefinition = "TEXT")
    private String encryptedPayload;

    public UUID getId()                     { return id; }
    public String getTicketNumber()         { return ticketNumber; }
    public String getDisplayName()          { return displayName; }
    public String getEncryptedPayload()     { return encryptedPayload; }
}
