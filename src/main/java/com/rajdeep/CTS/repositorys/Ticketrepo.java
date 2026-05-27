package com.rajdeep.CTS.repositorys;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;
import com.rajdeep.CTS.models.Ticket;
//import com.rajdeep.CTS.models.User;

public interface Ticketrepo extends JpaRepository<Ticket, Long> {

    Ticket findByTicketNumber(String ticketNumber);

    List<Ticket> findByCreatedByUserId(Long userId);

	long countByStatus(String string);
	
	
}
