package com.meridian.iga.repository;

import com.meridian.iga.model.AssessmentTicket;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface AssessmentTicketRepository extends JpaRepository<AssessmentTicket, UUID> {
    Optional<AssessmentTicket> findByTicketNumber(String ticketNumber);
    List<AssessmentTicket> findAllByOrderByDisplayNameAsc();
}
