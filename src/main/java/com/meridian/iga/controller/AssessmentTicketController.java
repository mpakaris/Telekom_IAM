package com.meridian.iga.controller;

import com.meridian.iga.model.AssessmentTicket;
import com.meridian.iga.service.AssessmentTicketService;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.Map;

@Controller
@RequestMapping("/ui/tickets")
public class AssessmentTicketController {

    private static final String SESSION_UNLOCKED = "tickets_unlocked";
    private static final String SESSION_CODE     = "tickets_code";

    private final AssessmentTicketService service;

    public AssessmentTicketController(AssessmentTicketService service) {
        this.service = service;
    }

    @GetMapping
    public String inbox(Model model, HttpSession session) {
        model.addAttribute("tickets", service.listAll());
        model.addAttribute("unlocked", Boolean.TRUE.equals(session.getAttribute(SESSION_UNLOCKED)));
        return "tickets";
    }

    @PostMapping("/unlock")
    public String unlock(@RequestParam String accessCode,
                         HttpSession session,
                         RedirectAttributes ra) {
        String code = accessCode.trim().toUpperCase();
        if (!service.validateCode(code)) {
            ra.addFlashAttribute("error", "Invalid access code.");
        } else {
            session.setAttribute(SESSION_UNLOCKED, true);
            session.setAttribute(SESSION_CODE, code);
        }
        return "redirect:/ui/tickets";
    }

    @GetMapping("/{ticketNumber}")
    public String view(@PathVariable String ticketNumber,
                       Model model,
                       HttpSession session) {
        if (!Boolean.TRUE.equals(session.getAttribute(SESSION_UNLOCKED))) {
            return "redirect:/ui/tickets";
        }
        String code = (String) session.getAttribute(SESSION_CODE);
        service.findByNumber(ticketNumber).ifPresent(t -> {
            model.addAttribute("ticket", t);
            Map<String, Object> payload = service.decryptTicket(t, code);
            if (payload != null) model.addAttribute("payload", payload);
        });
        return "ticket-detail";
    }
}
