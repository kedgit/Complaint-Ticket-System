package com.rajdeep.CTS.controllers;


import java.time.LocalDate;
//import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.rajdeep.CTS.models.AssignTicket;
import com.rajdeep.CTS.models.Ticket;
import com.rajdeep.CTS.models.User;
import com.rajdeep.CTS.services.TicketService;
import com.rajdeep.CTS.services.Userservice;

import jakarta.servlet.http.HttpSession;

@Controller
public class Ticketcontroller {

    @Autowired
    TicketService ts;
    @Autowired
    Userservice us;
    @GetMapping("/userdashboard/viewticketbyuser")
    public String viewUserAllTickets(@ModelAttribute Ticket ticket, HttpSession session, Model model) {

        User logged = (User) session.getAttribute("loggedUser");
        if (logged == null) {
            return "redirect:/login";
        }

        // Admin view
        if ("admin".equals(logged.getRole())) {
            List<Ticket> tickets = ts.getAllTickets();
            model.addAttribute("ticketsList", tickets);
            return "viewticketbyadmin";
        }

        // Customer view
        Long userId = logged.getUserId();
        List<Ticket> tickets = ts.getAllTicketsByUserId(userId);
        model.addAttribute("tickets", tickets);
        return "viewticketbyuser";
    }

    @PostMapping("/userdashboard/complaintform/save")
    public String saveTicket(@ModelAttribute Ticket ticket, HttpSession session) {
        User logged = (User) session.getAttribute("loggedUser");
        if (logged == null) {
            return "redirect:/login";
        }

        // Generate random ticket number
        ticket.setTicketNumber(String.valueOf((int) (Math.random() * 9000 + 1000)));

        ts.saveTicket(ticket, logged.getUserId());
        return "redirect:/userdashboard?success=1";
    }

    @GetMapping("/userdashboard/viewticketbyuser/editTicket")
    public String editTicket(@RequestParam("id") String ticketNumber, Model model, HttpSession session) {
        User logged = (User) session.getAttribute("loggedUser");
        if (logged == null) {
            return "redirect:/login";
        }

        Ticket ticket = ts.getTicketByNumber(ticketNumber);
        if (ticket == null) {
            return "redirect:/userdashboard/viewticketbyuser";
        }

        model.addAttribute("tickets", ticket);
        model.addAttribute("editMode", true);

        	return "complaintform";
        
    }

    @PostMapping("/userdashboard/complaintform/update")
    public String updateTicket(@ModelAttribute Ticket ticket, HttpSession session) {
        User logged = (User) session.getAttribute("loggedUser");
        if (logged == null) {
            return "redirect:/login";
        }

        ts.updateTicket(ticket);
        return "redirect:/userdashboard?update=1";
    }

    @PostMapping("/userdashboard/viewticketbyuser/deleteTicket")
    public String deleteTicket(@RequestParam("ticketNumber") String ticketNumber) {
        ts.deleteTicket(ticketNumber);
        return "redirect:/userdashboard?delete=1";
    }
    
    @GetMapping("/admindashboard/assign/{id}")
    public String showAssignForm(@PathVariable String id, Model model) {
        Ticket ticket = ts.getTicketByNumber(id);
        List<User> staffList = us.getAllStaff();
        
       // debug for staff return
        // staffList.forEach(s -> System.out.println(s.getUserId() + " - " + s.getName() + " - " + s.getRole()));

        
        if(ticket == null) {
            return "redirect:/admindashboard"; 
        }

        model.addAttribute("ticket", ticket);
        model.addAttribute("staffList", staffList);
        model.addAttribute("currentDate", LocalDate.now());

        return "tickets-assign";
    }
    
    @PostMapping("/tickets/assign")
    public String assignTicketToStaff(
            @RequestParam("ticketId") String ticketNumber,
            @RequestParam("createdBy") Long userId,
            @RequestParam("staffId") Long staffId,
            @RequestParam("status") String status,
            @RequestParam @DateTimeFormat(pattern = "yyyy-MM-dd") LocalDate date) {

        ts.assignTicket(ticketNumber, userId, staffId, status, date);

        return "redirect:/admindashboard/viewticketbyadmin";
    }

    

}
