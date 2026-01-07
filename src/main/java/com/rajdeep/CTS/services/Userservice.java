package com.rajdeep.CTS.services;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.rajdeep.CTS.models.User;
import com.rajdeep.CTS.repositorys.Userrepo;

@Service
public class Userservice {

    @Autowired
    private Userrepo userrepo;

    public void saveUser(User user) {
        userrepo.save(user);
    }

    public User loginuser(String email) {
        return userrepo.findByEmail(email);
    }

    public List<User> getAllUsers() {
        return userrepo.findAll();
    }

    public Optional<User> userbyid(Long userId) {
        return userrepo.findById(userId);
    }

    public void deleteUser(Long userId) {
        User user = userrepo.findByUserId(userId);
        if (user == null) {
            throw new RuntimeException("User not found");
        }
        userrepo.deleteById(userId);
    }
    
    public List<User> getAllStaff() {
        return userrepo.findByRole("staff");
    }
}
