package com.rajdeep.CTS.repositorys;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.rajdeep.CTS.models.AssignTicket;

public interface AssignTicketRepo extends JpaRepository<AssignTicket,Long>{

	List<AssignTicket> findByAssignedTo_UserId(Long userId);

}
