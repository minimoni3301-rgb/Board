package com.green.board.users.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.users.dto.UserDto;
import com.green.board.users.mapper.userMapper;

@Controller
@RequestMapping("/Users")
public class Usercontroller {
	
	@Autowired
	private userMapper userMapper;
	
	// /Users/WriteForm
	@RequestMapping("/WriteForm") // 처음 <사용자 추가> 페이지에 보이는 화면
	public ModelAndView writeForm() {
		
		 ModelAndView mv = new ModelAndView();
		 mv.setViewName("users/write");  //user/write.jsp 
		 return   mv;
	}
	
	
	
	// /Users/Write
	@RequestMapping("/Write") // 등록 버튼을 눌렀을 때 
	public ModelAndView write(UserDto userDto) {
	    // 넘어온 값
		System.out.println("userDto:" + userDto);
	
	//DB에 저장 : INSERT
	userMapper.insertUser(userDto);	
		
	//조회 페이지로 이동 	
	ModelAndView mv = new ModelAndView();
	mv.setViewName("redirect:/Users/List");
	return      mv;
	}
	
	
	
	@RequestMapping("/List") // DB에 저장된 USER 리스트 확인하기 
	public ModelAndView list() {
	
	List<UserDto> userList = userMapper.getUserList();
	
	ModelAndView mv = new ModelAndView();
	mv.addObject("userList", userList );
	mv.setViewName("users/list");
	return      mv;
	}
	
	
	// http://localhost:8080/Users/Delete?userid=style
	@RequestMapping("/Delete")
	public ModelAndView delete(UserDto userDto) {
		
		//db에서 넘어온 userid 삭제
		userMapper.deleteUser(userDto);
		
		//삭제 후 목록 페이지로 이동
		ModelAndView mv = new ModelAndView();
		mv.setViewName("redirect:/Users/List");
		return mv;
	}
	
	
	//http://localhost:8080/Users/UpdateForm?userid=
	@RequestMapping("/UpdateForm")
	public ModelAndView updateForm(UserDto userDto) {
	
	  //수정할 자료를 검색  (어떤걸 수정하려고 검색했는지)
	  UserDto user  = userMapper.getUser(userDto);
	  
	  //검색한 자료를 model에 담아서 update.jsp로 보낸다. 
	  ModelAndView mv = new ModelAndView();
	  mv.addObject("user", user);
	  mv.setViewName("users/update");
	  //담은 date를 가지고 update.jsp로 이동한다. 
	
	  return mv;
	}
	
	
	@RequestMapping("/Update")
	public ModelAndView update(UserDto userDto) {
		
	//새로 입력된 데이터로 db를 수정
	userMapper.updateUser(userDto);

	// 목록 조회 페이지로 이동
	ModelAndView mv = new ModelAndView();
	mv.setViewName("redirect:/Users/List");
	return mv;
		

	}
	
	
}
