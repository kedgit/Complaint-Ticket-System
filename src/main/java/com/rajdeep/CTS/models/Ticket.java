package com.rajdeep.CTS.models;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

import jakarta.persistence.*;

@Entity
@Table(name = "tickets")
public class Ticket {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(unique = true)
    private String ticketNumber;

    private String title;
    private String description;
    private String status = "Pending";

    private LocalDate createdate;
    private LocalTime createtime;

    @Column(name = "updated_at")
    private LocalDateTime updatedAt;

    // Ticket creator (User)
    @ManyToOne
    @JoinColumn(name = "user_id")  // foreign key column
    private User createdBy;

    // Assignments for this ticket
    @OneToMany(mappedBy = "ticket", cascade = CascadeType.ALL)
    private List<AssignTicket> assignments;

    @PrePersist
    public void onCreate() {
        this.createtime = LocalTime.now();
        this.createdate = LocalDate.now();
        this.updatedAt = LocalDateTime.now();
    }

    @PreUpdate
    public void onUpdate() {
        this.updatedAt = LocalDateTime.now();
    }

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTicketNumber() { return ticketNumber; }
    public void setTicketNumber(String ticketNumber) { this.ticketNumber = ticketNumber; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public LocalDate getCreatedate() { return createdate; }
    public LocalTime getCreatetime() { return createtime; }
    public LocalDateTime getUpdatedAt() { return updatedAt; }

    public User getCreatedBy() { return createdBy; }
    public void setCreatedBy(User createdBy) { this.createdBy = createdBy; }

    public List<AssignTicket> getAssignments() { return assignments; }
    public void setAssignments(List<AssignTicket> assignments) { this.assignments = assignments; }
}
