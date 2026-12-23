package com.green.board.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseBody;

@Controller
public class HomeController {

	
	// http://localhost:8080/
	@RequestMapping("/")
	public String home() {
		return "home"; // "/WEB-INF/views/" + "home" + ".jsp" (application.properties에있는)
		
	}
	
	//http://localhost:8080/test
	@RequestMapping("/test")
	@ResponseBody         //jsp를 찾는게 아니고 html 자체를 출력할 때 사용
	public String test() {
		return "<h2>hello</h2>";
	}
	
	
	
	
	
}
