package com.spring.springGreen9.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class HomeController {
	
	@RequestMapping(value = {"/", "/h"}, method = RequestMethod.GET)
	public String home(Model model) {
		model.addAttribute("msg", "Sinterceptor.AI에 오신 걸 환영해!");
		
		return "home"; 
	}
}