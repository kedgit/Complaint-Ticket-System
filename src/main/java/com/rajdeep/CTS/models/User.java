package com.rajdeep.CTS.models;

import java.util.List;

import jakarta.persistence.*;

@Entity
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long userId;

    private String name;
    private String email;
    private String password;
    private String confirm_password;
    private String role = "customer";

    // Tickets created by this user
    @OneToMany(mappedBy = "createdBy", cascade = CascadeType.ALL)
    private List<Ticket> ticketsCreated;

    // Assignments where this user is assigned (staff)
    @OneToMany(mappedBy = "assignedTo", cascade = CascadeType.ALL)
    private List<AssignTicket> ticketsAssigned;

    // Assignments created by this user (role=customer)
    @OneToMany(mappedBy = "createdBy", cascade = CascadeType.ALL)
    private List<AssignTicket> assignmentsCreated;

    // Getters and Setters
    public Long getUserId() { return userId; }
    public void setUserId(Long userId) { this.userId = userId; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getConfirm_password() { return confirm_password; }
    public void setConfirm_password(String confirm_password) { this.confirm_password = confirm_password; }

    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    public List<Ticket> getTicketsCreated() { return ticketsCreated; }
    public void setTicketsCreated(List<Ticket> ticketsCreated) { this.ticketsCreated = ticketsCreated; }

    public List<AssignTicket> getTicketsAssigned() { return ticketsAssigned; }
    public void setTicketsAssigned(List<AssignTicket> ticketsAssigned) { this.ticketsAssigned = ticketsAssigned; }

    public List<AssignTicket> getAssignmentsCreated() { return assignmentsCreated; }
    public void setAssignmentsCreated(List<AssignTicket> assignmentsCreated) { this.assignmentsCreated = assignmentsCreated; }
}
