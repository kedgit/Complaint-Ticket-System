# Complaint Ticket System

A web-based Complaint Ticket System that helps users raise complaints and track their resolution status, while admins can manage, assign, and resolve tickets efficiently.

## Features
- User registration and login
- Create and track complaint tickets
- Ticket status: Open, In Progress, Resolved, Closed
- Admin dashboard for ticket management
- Role-based access (User / Admin)
- Search and filter complaints
- Secure authentication

## Tech Stack
- Backend: Java, Spring Boot
- Frontend: HTML, CSS, JSP
- Database: PostgreSQL
- Build Tool: Maven
- Version Control: Git & GitHub
- CI/CD: Jenkins (optional)

## Project Structure
src/main/java
src/main/

## API Endpoints
- GET /admindashboard 
- GET /userdashboard
- GET /staffdashboard
- Post /admindashboard/addUser
- Post /admindashboard/editTicket{id}
- Post /admindashboard/deleteTicket{id}
- GET /admindashboard/viewTickets
- GET /userdashboard/editTicket

## Future Enhancements
- Email Notification
- role based reports
- deployment on cloud
## Author 
Kedar Mhetre

## License
This project is for learning and educational purpose.. 
