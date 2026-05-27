package com.rajdeep.CTS.repositorys;

import java.util.List;
//import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.rajdeep.CTS.models.User;

@Repository
public interface Userrepo extends JpaRepository <User,Long>{

	User findByEmail(String email);
	//Optional <User> findById(Long userId);
	User findByUserId(Long userId);
	List<User> findByRole(String role);
}
