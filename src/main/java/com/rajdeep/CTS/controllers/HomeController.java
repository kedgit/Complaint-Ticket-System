package com.rajdeep.CTS.controllers;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.rajdeep.CTS.models.AssignTicket;
import com.rajdeep.CTS.models.User;
import com.rajdeep.CTS.repositorys.AssignTicketRepo;
import com.rajdeep.CTS.services.TicketService;
import com.rajdeep.CTS.services.Userservice;

import jakarta.servlet.http.HttpSession;

@Controller
public class HomeController {
	
	@Autowired
	private Userservice userservice;
	
	@Autowired
	private TicketService ts;
	
	@Autowired
    AssignTicketRepo at;
	
	@GetMapping("/index")
	public String index() {
		return "index";
	}
	
    @GetMapping("/register")
    public String showRegisterPage() {
        return "register";   // renders register.jsp
    }
    
    @PostMapping("/register")
    public String register(@ModelAttribute User user) {
    	userservice.saveUser(user);
    	return "redirect:/login?success=1";
    }

    @GetMapping("/login")
    public String showLoginPage() {
        return "login";      // renders login.jsp
    }
    
    @GetMapping("/logout")
    public String logout(HttpSession session) {
    	session.invalidate();
    	return "redirect:/index";
    }
    @GetMapping("/access_denied")
    public String access_denied() {
    	return "access_denied";
    }
    
    @GetMapping("/userdashboard")
    public String userdashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null) {
            // No user logged in, redirect to login
            return "redirect:/login";
        }
        
        if (!"customer".equals(loggedUser.getRole())) {
        	
        	if("admin".equals(loggedUser.getRole())) {
            	model.addAttribute("user", loggedUser);
                return "userdashboard";
            }
        	return "redirect:/access_denied"; 
        }
         
        // Add user info to the model for the JSP/Thymeleaf page
        model.addAttribute("user", loggedUser);
        return "userdashboard";
    }


    @GetMapping("/admindashboard")
    public String admindashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null) {
            // No user logged in, redirect to login
            return "redirect:/login";
        }
        
        // check role 
        if (!"admin".equals(loggedUser.getRole())) {
            return "redirect:/access_denied"; 
        }
        
        // count pending ticket
        model.addAttribute("totalCount", ts.getTotalTicketCount());
        model.addAttribute("pendingCount", ts.getPendingTicketCount());
        model.addAttribute("assignedCount", ts.getAssignedTicketCount());
        model.addAttribute("solvedCount", ts.getSolvedTicketCount());
        
        // Add user info to the model for the JSP/Thymeleaf page
        model.addAttribute("user", loggedUser);
        return "admindashboard";
    }
    
    @GetMapping("/staffdashboard")
    public String staffdashboard(HttpSession session, Model model) {
        User loggedUser = (User) session.getAttribute("loggedUser");
      
        if (loggedUser == null) {
            // No user logged in, redirect to login
            return "redirect:/login";
        }

        // check role
        if (!"staff".equals(loggedUser.getRole())) {
        	
        	if("admin".equals(loggedUser.getRole())) {
            	model.addAttribute("user", loggedUser);
                return "staffdashboard";
            }
            return "redirect:/access_denied"; 
        }
        
        List<AssignTicket> assignedTickets =
                at.findByAssignedTo_UserId(loggedUser.getUserId());

        model.addAttribute("assignedTickets", assignedTickets);
        // Add user info to the model for the JSP/Thymeleaf page
        model.addAttribute("user", loggedUser);
        model.addAttribute("assignedTickets", assignedTickets);
        return "staffdashboard";
    }
    
    @PostMapping("/login")
    public String login(@RequestParam String email,@RequestParam String password,HttpSession session,Model model) {
    	
    	User existuser=userservice.loginuser(email);
    	
    	if (existuser == null || !existuser.getPassword().equals(password)) {
            model.addAttribute("error", "Invalid Email or Password");
            return "login";  // stay on login page
        }
    	 // store user in session
        session.setAttribute("loggedUser", existuser);

        // check role & redirect
        switch (existuser.getRole()) {
            case "admin":
                return "redirect:/admindashboard";
            case "customer":
                return "redirect:/userdashboard";
            case "staff":
            	return "redirect:/staffdashboard";
            default:
                return "redirect:/access-denied";
        }
    	
    }
    
    @GetMapping("userdashboard/complaintform")
    public String complaintform() {
    	return "complaintform";
    }
}

