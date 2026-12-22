package com.meridian.iga.service;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.meridian.iga.model.AssessmentTicket;
import com.meridian.iga.repository.AssessmentTicketRepository;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.Optional;

@Service
public class AssessmentTicketService {

    private final AssessmentTicketRepository repo;
    private final TicketCryptoService        crypto;
    private final ObjectMapper               mapper;

    public AssessmentTicketService(AssessmentTicketRepository repo,
                                   TicketCryptoService crypto,
                                   ObjectMapper mapper) {
        this.repo   = repo;
        this.crypto = crypto;
        this.mapper = mapper;
    }

    public List<AssessmentTicket> listAll() {
        return repo.findAllByOrderByDisplayNameAsc();
    }

    public Optional<AssessmentTicket> findByNumber(String ticketNumber) {
        return repo.findByTicketNumber(ticketNumber);
    }

    public boolean validateCode(String code) {
        return repo.findAllByOrderByDisplayNameAsc().stream()
                .findFirst()
                .map(t -> decryptTicket(t, code) != null)
                .orElse(false);
    }

    @SuppressWarnings("unchecked")
    public Map<String, Object> decryptTicket(AssessmentTicket ticket, String code) {
        String json = crypto.decrypt(ticket.getEncryptedPayload(), code);
        if (json == null) return null;
        try {
            return (Map<String, Object>) mapper.readValue(json, Map.class);
        } catch (Exception e) {
            return null;
        }
    }
}
