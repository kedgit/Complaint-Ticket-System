package com.rajdeep.CTS.services;

import java.sql.Timestamp;
import java.time.LocalDate;
//import java.time.LocalDateTime;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.rajdeep.CTS.models.AssignTicket;
import com.rajdeep.CTS.models.Ticket;
import com.rajdeep.CTS.models.User;
import com.rajdeep.CTS.repositorys.AssignTicketRepo;
import com.rajdeep.CTS.repositorys.Ticketrepo;
import com.rajdeep.CTS.repositorys.Userrepo;

@Service
public class TicketService {

    @Autowired
    private Ticketrepo ticketRepository;

    @Autowired
    private Userrepo userRepository;
    
    @Autowired
    private AssignTicketRepo ar;

    // Save a ticket and automatically assign createdBy
    public Ticket saveTicket(Ticket ticket, Long userId) {
        User user = userRepository.findById(userId)
                .orElseThrow(() -> new RuntimeException("User not found"));

        ticket.setCreatedBy(user);
        return ticketRepository.save(ticket);
    }

    // Fetch all tickets
    public List<Ticket> getAllTickets() {
        return ticketRepository.findAll();
    }

    // Fetch ticket by ID
    public Ticket getTicket(Long id) {
        return ticketRepository.findById(id).orElse(null);
    }

    // Fetch ticket by ticket number
    public Ticket getTicketByNumber(String ticketNumber) {
        return ticketRepository.findByTicketNumber(ticketNumber);
    }

    // Fetch tickets by user ID
    public List<Ticket> getAllTicketsByUserId(Long userId) {
        return ticketRepository.findByCreatedByUserId(userId);
    }
    
    public List<Ticket> getAttTickets(Ticket ticket){
    	return ticketRepository.findAll();
    }
    
    // Update ticket (does not overwrite createdBy)
    public Ticket updateTicket(Ticket ticket) {
        Ticket existingTicket = ticketRepository
                .findByTicketNumber(ticket.getTicketNumber());

        if (existingTicket == null) {
            throw new RuntimeException("Ticket not found");
        }

        existingTicket.setTitle(ticket.getTitle());
        existingTicket.setDescription(ticket.getDescription());
        existingTicket.setStatus(ticket.getStatus());

        return ticketRepository.save(existingTicket);
    }

    // Delete ticket by ticket number
    @Transactional
    public void deleteTicket(String ticketNumber) {
        Ticket ticket = ticketRepository.findByTicketNumber(ticketNumber);
        if (ticket == null) {
            throw new RuntimeException("Ticket not found");
        }

        ticketRepository.delete(ticket);
    }

    // Total tickets
    public long getTotalTicketCount() {
        return ticketRepository.count();
    }

    // Pending tickets
    public long getPendingTicketCount() {
        return ticketRepository.countByStatus("Pending"); // match DB
        // OR: countByStatusIgnoreCase("pending") for safety
    }

    // Assigned tickets
    public long getAssignedTicketCount() {
        return ticketRepository.countByStatus("Assigned");
    }

    // Solved tickets
    public long getSolvedTicketCount() {
        return ticketRepository.countByStatus("Closed");
    }

    // assign ticket to staff
    public AssignTicket assignTicket(String ticketNumber,
            Long userId,
            Long staffId,
            String status,
            LocalDate date) {

    	// 1 Fetch Ticket
    	Ticket ticket = ticketRepository.findByTicketNumber(ticketNumber);
    		if (ticket == null) {
    			throw new RuntimeException("Ticket not found");
    		}

    	// 2️ Fetch Creator
    	User createdBy = userRepository.findByUserId(userId);
    		if (createdBy == null) {
    			throw new RuntimeException("Creator not found");
    		}

    	// 3️ Fetch Staff
    		User staff = userRepository.findByUserId(staffId);
    		if (staff == null) {
    			throw new RuntimeException("Staff not found");
    		}

    	// 4️ Create AssignTicket
    		AssignTicket at = new AssignTicket();
    			at.setTicket(ticket);          
    			at.setCreatedBy(createdBy);    
    			at.setAssignedTo(staff);       
    			at.setStatus(status);
    			at.setAssignDate(date);

    			ticket.setStatus(status);
    		    ticketRepository.save(ticket);
    		    
    			return ar.save(at);
    		}

    
}
