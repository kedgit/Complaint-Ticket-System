package com.rajdeep.CTS.controllers;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.rajdeep.CTS.models.Ticket;
import com.rajdeep.CTS.models.User;
import com.rajdeep.CTS.services.TicketService;
import com.rajdeep.CTS.services.Userservice;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/admindashboard")
public class AdminController {
	
	@Autowired
    private Userservice us;
	@Autowired
	private TicketService ts;

    @GetMapping("/allusers")
    public String viewAllUsers(Model model) {
        List<User> users = us.getAllUsers();
        model.addAttribute("users", users);
        return "Allusers"; // JSP file: users.jsp
    }
    
    @GetMapping("/editUser/{id}")
    public String editUser(@PathVariable("id") Long userId, Model model) {
        Optional<User> user = us.userbyid(userId);
        model.addAttribute("user", user);
        return "edituser"; // JSP for editing
    }
    
    @PostMapping("/deleteUser/{id}")
    public String deleteUser(@PathVariable("id") Long userId) {
    	us.deleteUser(userId);
    	return "redirect:/admindashboard?delete=1";
    }
    
    @GetMapping("/AddStaff")
    public String showAddStaffForm(Model model) {
        model.addAttribute("user", new User());  // bind empty User object
        return "addstaff";  // returns addstaff.jsp
    }

    // Handle form submission
    @PostMapping("/AddStaff")
    public String saveStaff(@ModelAttribute("user") User user) {

        // Optional: add password confirmation check here
        if (user.getPassword() == null || !user.getPassword().equals(user.getConfirm_password())) {
            // handle error, maybe add a message attribute
            return "addstaff";
        }

        us.saveUser(user);  // save user to DB
        return "redirect:/admindashboard/allusers?added=1";  // redirect after save
    }
    
    @GetMapping("/viewticketbyadmin")
    public String viewAllTickets(@ModelAttribute Ticket ticket, HttpSession session, Model model) {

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
        return "redirect:/admindashboard";
    }

    @GetMapping("/viewticketbyadmin/editTicket")
    public String editTicket(@RequestParam("id") String ticketNumber, Model model, HttpSession session) {
        User logged = (User) session.getAttribute("loggedUser");
        if (logged == null) {
            return "redirect:/login";
        }

        Ticket ticket = ts.getTicketByNumber(ticketNumber);
        if (ticket == null) {
            return "redirect:/admindashboard/viewticketbyadmin";
        }

        model.addAttribute("tickets", ticket);
        model.addAttribute("editMode", true);

        	return "complaintform";
    }
    
    @PostMapping("/viewticketbyadmin/deleteTicket")
    public String deleteTicket(@RequestParam("ticketNumber") String ticketNumber) {
        ts.deleteTicket(ticketNumber);
        return "redirect:/admindashboard?delete=1";
    }
}
