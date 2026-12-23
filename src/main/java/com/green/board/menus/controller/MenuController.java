package com.green.board.menus.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import com.green.board.menus.dto.MenuDto;
import com.green.board.menus.mapper.MenuMapper;

@Controller 
public class MenuController {
	
	//의존성 주입 
	//Interface는 new 자체가 불가능하다. 
	@Autowired
	private MenuMapper menuMapper;
	
	
	// write는 화면에 입력한 것을 DB에 넣었다면
	// list는 DB에 저장된 목록을 가져와서 list.jsp로 전달해주는 과정 
	@RequestMapping("/Menus/List")
	public String list(Model model) {
		
		// 데이터 목록을 조회
		List<MenuDto> menuList = menuMapper.getMenuList();
		System.out.println(menuList);
		
		// jsp 파일에 담을 자료를 만들어야한다.
		/*[MenuDto [menu_id=MENU04, menu_name=JAVA, menu_seq=1], 
		MenuDto [menu_id=MENU01, menu_name=HTML, menu_seq=2], 
		MenuDto [menu_id=MENU02, menu_name=CSS, menu_seq=3], 
		MenuDto [menu_id=MENU03, menu_name=JAVASCRIPT, menu_seq=4]]
	    */
		
		//sysoutd은 개발자만 보는 콘솔창에 출력한 것
		//실제 사용자가 보는 웹화면에 출력하기 위해 list.jsp로 데이터를 배달하기위해서 model사용
		// 현재 컨트롤러에 있는 menuList는 MenuController.java 안에만 갇혀있는 지역변수다.
		// list.jsp와는 전혀 다른공간이기 때문에 list.jsp는 이것을 쓸 수 없다
		// 그래서 medel 이라는 쟁반을 만들어서 전달한다. 
		model.addAttribute("menuList",menuList);
		
		
		return "menus/list"; //jsp 호출
	}
	
	//
	@RequestMapping("/Menus/WriteForm") //브라우저 주소창에 입력하는 형태
	public String writeForm() {
		return "menus/write"; // "/WEB-INF/views/" + "menus" + "write.jsp"
		                      // 실제로 그 주소로 들어왔을때 연결될 jsp 파일 경로  
	}
	
	
	@RequestMapping("/Menus/Write")
	   public String write(MenuDto menuDto, Model model) {
		// 넘어온 값 
		System.out.println(menuDto);//toString은 생략가능
		//Dto는 빈상자에 데이터를 담아주는 역할 (데이터가 늘어났을때 한꺼번에 전달할 수 있음)
		
		// db에 저장
		menuMapper.insertMenu(menuDto);
		
		return "redirect:/Menus/List";
		
		//컨트롤러는 안내자 역할만 함
		//실제 DB와 연결은 MenuMapper가 실행
		//그래서 menuMapper호출해서 menuDto를 넘겨준다.
		//컨트롤러는 xml을 직접 실행하거나 호출할 수 없다.
		
		
		/*
		List<MenuDto> menuList = menuMapper.getMenuList();
		model.addAttribute("menuList",menuList);
		return"menus/list"; //목록보기 
		*/
			
	}
	
	
	/*
	 public String write(String menu_id, String menu_name, int menu_seq) {
		System.out.println(menu_id);
		System.out.println(menu_name);
		System.out.println(menu_seq);
		
		return "menus/list";*/
	}
	
	
	
	
