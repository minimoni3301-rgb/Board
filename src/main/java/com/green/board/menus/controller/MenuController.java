package com.green.board.menus.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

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
		
		//sysout은 개발자만 보는 콘솔창에 출력한 것
		//실제 사용자가 보는 웹화면에 출력하기 위해 list.jsp로 데이터를 배달하기위해서 model사용
		// 현재 컨트롤러에 있는 menuList는 MenuController.java 안에만 갇혀있는 지역변수다.
		// list.jsp와는 전혀 다른공간이기 때문에 list.jsp는 이것을 쓸 수 없다
		// 그래서 medel 이라는 쟁반을 만들어서 전달한다. 
		model.addAttribute("menuList",menuList);
		// 데이터를 화면(view)로 전달할때는 model과 addAtribute가 한쌍으로 쓰임
		
		return "menus/list"; //jsp 호출
	}
	
	//
	@RequestMapping("/Menus/WriteForm") //브라우저 주소창에 입력하는 형태
	public String writeForm() {
		return "menus/write"; // "/WEB-INF/views/" + "menus" + "write.jsp"
		                      // 실제로 그 주소로 들어왔을때 연결될 jsp 파일 경로  
	}
	
	
	@RequestMapping("/Menus/Write")
	  // write.jsp에서 사용자가 입력한 자료를 받아서 MenuDto 모양의 새상자를 만든뒤 menuDto라는 이름으로 담ㄷ는다
	  // MenuDto.java는 자료가 들어있는 곳이 아니라 상자임 진짜 자료는 write.jsp에서 날라옴
	   public String write(MenuDto menuDto) {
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
	
	// /Menus/Delete?menu_id=MENU09
	// @RequestMapping은 ? 앞의 글자까지 찾아간다.
	
	@RequestMapping("/Menus/Delete") 
	 public String  delete(String menu_id) {
		
		MenuDto menuDto = new MenuDto(menu_id, null,0);
		
		
		// menu_id 데이터를 삭제 
		menuMapper.deleteMenu( menuDto );
		//menuDto는 
		return "redirect:/Menus/List";
	}
	
	//http://localhost:8080/Menus/UpdateForm?menu_id=MENU04
	@RequestMapping("/Menus/UpdateForm") 
	//? 뒤에 오는 걸 ( ) 괄호 안에 받는 타입을 넣는다
	public ModelAndView updateForm(String menu_id ) {
		
		MenuDto menuDto = new MenuDto(menu_id, null,0); // 넘겨줄 값 (인터페이스에서 받을 수 있는 형태로 바꿔서 넘겨준다) 
		//넘어온 menu_id로 수정할 데이터를 조회한다
		MenuDto menu = menuMapper.getMenu( menuDto );  // 조회된 메뉴 (수정을 누른 데이터의 원래 정보가 뭔지 조회함)
		
		//여기까지가 내가 누른 데이터가 뭔지 DB에서 조회하는 과정이다. 
		
		//아래는 인터페이스를 통해서 받아온 DB데이터를 JSP로 전달하는 과정이다. 
		ModelAndView mv = new ModelAndView(); //상자 만들기 
		mv.addObject("menu", menu); // db에서 가지고온 데이터 상자에 담기 (jsp에게 건내주기 위해서)
		mv.setViewName("menus/update"); // 상자를 어디로 배달할지 -> 이제 업데이트 파일을 만들자 
		
		return mv ; //menu/update.jsp -> 수정항목을 입력할 jsp
	}
	
	
	/*@RequestMapping("/Menus/UpdateForm")
	public String updateForm(String menu_id Model model) {
		MenuDto menuDto = new MenuDto(menu_id, null,0);
		MenuDto menu    = menuMapper.getMenu(menuDto);
		
		model.addAttribute("menu", menu);
	}
	*/
	
	
	
	
	// 등록을 눌렀을 때 일어나는 일
	@RequestMapping("Menus/Update")
	 public ModelAndView update (MenuDto menuDto) {
		
		// 넘어온 정보로 db를 수정, 받아올 값은 없기때문에 앞에 변수가 없다.  
		menuMapper.updateMenu(menuDto);
		
		//수정 후 목록으로 이동 (DB 수정은 끝났고 주소를 새로 요청해서 최신 목록 화면띄우기)
		ModelAndView mv = new ModelAndView();
		mv.setViewName("redirect:/Menus/List");
		return mv;
	}
	
	
	@RequestMapping("/Menus/WriteForm2")
	public ModelAndView writeForm2() {
		ModelAndView mv = new ModelAndView();
		mv.setViewName("menus/write2");
		return mv;
	}
	
	
	
	
	//http://localhost:8080/Menus/Write2?menu_name=
	@RequestMapping("/Menus/Write2")
	public String write2(String menu_name ) {
		
		// 넘어온 menu_name으로 새로운 메뉴를 추가한다. (db에 추가)
		MenuDto menuDto = new MenuDto(null,menu_name,0);
		menuMapper.insertMenu2(menuDto);
		
		// 목록보기 (추가한데이터를 가지고와서 jsp에 전달한다) 
		return "redirect:/Menus/List";
	}
	
	
	
	}
	
	
	
	
