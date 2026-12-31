package com.green.board.rest.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import com.green.board.users.dto.UserDto;
import com.green.board.users.mapper.userMapper;

//@Controller
@RestController
public class BoardApiController {

	@Autowired
	private userMapper userMapper;
	
	//*****************경로변수와 쿼리스트링방식 비교해보기 ****************
	// /dupIdCheck/sky7 
	@GetMapping("/dupIdCheck/{userid}") //중괄호는 들어오는 값이 계속 바뀐다는 의미
	// @ResponseBody
	public String dupIdCheck(@PathVariable String userid) {
		                     //@PathVariable 경로에 적힌 변수를 꺼내서 userid에 담는다
		UserDto userDto = new UserDto();
		userDto.setUserid(userid);
		
		//넘어온 userid로 db에서 조회한다. 
		// db에가서  그 아이디를 가진 회원이있는지 찾아온다
		UserDto user = userMapper.getUser(userDto);
		
		
	
		String result ="";
		if (user == null ) //db에 그 아이디가 없으면 결과로 null이 나옴
	    result ="<b class='green'>"+ userid +"는 사용가능한 아이디 입니다.";
		else
		result ="<b class='red'>"+ userid +"는 사용 할 수 없는 아이디 입니다.";
		return result;
	}
	
	
	// /dupIdCheck2/sky7 
	@GetMapping("/dupIdCheck2/{userid}") //중괄호는 들어오는 값이 계속 바뀐다는 의미
	public UserDto dupIdCheck2(@PathVariable String userid) {
		//@PathVariable 경로에 적힌 변수를 꺼내서 userid에 담는다
		UserDto userDto = new UserDto();
		// 빈상자를 하나 만들고 userDto라고 이름표 붙임
		userDto.setUserid(userid);
		//이름표 붙인 상자에 userid를 넣음
		
		//넘어온 userid로 db에서 조회한다. 
		// db에가서  그 아이디를 가진 회원이있는지 찾아온다
		//id가 담긴 userDto 상자를 통째로 db에 전달
		UserDto user = userMapper.getUser(userDto);
		
		
		return user;
		
	}
	  
}
