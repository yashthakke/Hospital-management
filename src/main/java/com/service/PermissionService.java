package com.service;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.mail.SimpleMailMessage;
import org.springframework.mail.javamail.JavaMailSender;
import org.springframework.stereotype.Service;

@Service
public class PermissionService {
	
	
	@Autowired
	private JavaMailSender sendmail;

	public void sendAcceptMail(String email, String staffName) {
	    SimpleMailMessage message = new SimpleMailMessage();
	    
	    message.setFrom("y0277331@gmail.com"); 
	    message.setTo(email);
	    message.setSubject("Staff Approval Notification - Smart Hospital");
	    
	    String mailBody = "Dear " + staffName + ",\n\n"
	            + "Congratulations! Your staff registration has been approved by Smart Hospital.\n"
	            + "You can now access the hospital management system.\n\n"
	            + "Best regards,\n"
	            + "Smart Hospital Management Team";
	    
	    message.setText(mailBody);
	    
	    sendmail.send(message);
	}

	
	public void sendRejectMail(String email, String staffName) {
	    SimpleMailMessage message = new SimpleMailMessage();
	    
	    message.setFrom("y0277331@gmail.com"); // your email
	    message.setTo(email);
	    message.setSubject("Staff Registration Update - Smart Hospital");
	    
	    String mailBody = "Dear " + staffName + ",\n\n"
	            + "We regret to inform you that your staff registration has not been approved at this time.\n"
	            + "Please review the requirements and try again after a minimum of 5 days.\n\n"
	            + "Thank you for your interest in Smart Hospital.\n\n"
	            + "Best regards,\n"
	            + "Smart Hospital Management Team";
	    
	    message.setText(mailBody);
	    
	    sendmail.send(message);
	}

	

}
