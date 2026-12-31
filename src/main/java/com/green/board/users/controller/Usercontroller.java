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
	// 앞으로 ModelAndView 라는 기능을 쓸건데 매번 ModelAndView라고 부를 수 없으니 mv라고 부르겠다
	mv.addObject("userList", userList );
	mv.setViewName("users/list");
	return      mv;
	}
	
	
	// http://localhost:8080/Users/Delete?userid=style
	@RequestMapping("/Delete")
	public ModelAndView delete(UserDto userDto) {
		//여기서 userDto는 누구를 눌렀는지 userid를 받아옴 나머지는 null
		
		//db에서 넘어온 userid 삭제
		//삭제만 하고 가져올 데이터는 없음
		userMapper.deleteUser(userDto);
		
		//삭제 후 목록 페이지로 이동
		ModelAndView mv = new ModelAndView();
		mv.setViewName("redirect:/Users/List");
		return mv;
	}
	
	
	//http://localhost:8080/Users/UpdateForm?userid=
	//********************단순 사용자 정보 수정 화면***********************
	@RequestMapping("/UpdateForm")
	public ModelAndView updateForm(UserDto userDto) {
	  //여기서 userDto는 누구를 눌렀는지 userid를 받아옴 나머지는 null
		
	  //수정할 자료를 검색  (어떤걸 수정하려고 검색했는지)
	  //userid만 있는 데이터를 userMapper에게 건네주고
	  // 전체데이터를 꺼내서 user 라는 이름표를 붙인다. 
	  UserDto user  = userMapper.getUser(userDto);
	  
	  //검색한 자료를 model에 담아서 update.jsp로 보낸다. 
	  ModelAndView mv = new ModelAndView();
	  mv.addObject("user", user);
	  mv.setViewName("users/update");
	  //담은 date를 가지고 update.jsp로 이동한다. 
	
	  return mv;
	  
	  
	  //만약에 내가 사용자 정보 수정화면에 기본 데이터를 안띄운다고 한다면,
	  //굳이 db에 데이터를 가지고 올 필요가 없고
	  /* @RequestMapping("/UpdateForm")
	  public ModelAndView updateForm(UserDto userDto) {
		  
		  ModelAndView mv = new ModelAndView();
		  mv.addObject("user", userDto);
		  mv.setViewName("users/update");
		  return mv;
		 
		  
	  }*/
	  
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
