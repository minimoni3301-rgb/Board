package com.green.board.board.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import com.green.board.board.dto.BoardDto;
import com.green.board.board.mapper.BoardMapper;
import com.green.board.menus.dto.MenuDto;
import com.green.board.menus.mapper.MenuMapper;

@Controller
@RequestMapping("/Board")
public class BoardController {

	@Autowired
	private MenuMapper  menuMapper;
	
	@Autowired
	private BoardMapper boardMapper;
	
	//여기 List가 userlist랑 다르게 (String menu_id)를 받아야 하는 이유
	// ?뒤에 꼬리표의 유무
	// userlist의 경우는 그냥 모든 사용자를 다 보여주면 되기때문에 따로 전달받을 값이 없음
	// 아래의 list같은 경우에는 게시판에서 어떤 메뉴를 눌렀는지를 알아야되기때문에 html에서 
	// 사용자가 무엇을 눌렀는지 받아오는것 
	@GetMapping("/List") 
	public ModelAndView list(String menu_id) {
		
		//******메뉴 목록 조회*********
		List<MenuDto>  menuList = menuMapper.getMenuList();
		//MenuDto는 한줄 한줄
		
		
		//******게시물 목록 조회*******
		List<BoardDto> boardList = boardMapper.getBoardList(menu_id);
		
		
				
		ModelAndView mv = new ModelAndView();
		// 화면에 보낼 데이터와 이동할 화면 경로를 한번에 담는 택배상자 만들기(mv)
		
		mv.addObject("menuList", menuList);
		// db에서 꺼낸 메뉴리스트를 menuList 이름표를 달기
		mv.addObject("boardList", boardList);
		mv.addObject("menu_id", menu_id);
		// db에서 꺼낸 메뉴리스트를 menu_id 이름표를 달기
		// 둘 다 mv 상자에 담아짐
		mv.setViewName("board/list");
		// 이상자를 들고 갈 목적지 
		return       mv;
	}
	
	//http://localhost:8080/Board/WriteForm?menu_id=MENU01
	@GetMapping("/WriteForm") 
    public ModelAndView writeForm(String menu_id) {
		//메뉴 목록조회 (제일 위에뜨는)
		List<MenuDto>  menuList = menuMapper.getMenuList();
		
		ModelAndView mv = new ModelAndView();
		mv.addObject("menuList", menuList);
		mv.addObject("menu_id", menu_id);
		mv.setViewName("board/write");
		return       mv;
	}
	
	@PostMapping("/Write")
	public ModelAndView write(BoardDto boardDto) {
		//사용자가 입력한 값들이 boardDto에 담겨서 넘어옴
		
		//컨트롤러를 통해서 db에 저장
		boardMapper.insertBoard(boardDto);
		
	    String   menu_id =  boardDto.getMenu_id();
		//내가 올린 게시물이 업로드된 리스트 확인 
		ModelAndView mv = new ModelAndView();
		mv.setViewName("redirect:/Board/List?menu_id=" + menu_id);
		return mv;
	}
	
	
	// /Board/View?menu_id=MENU01&idx=5
	@GetMapping("/View")
	public ModelAndView view(BoardDto boardDto) {
		//메뉴 목록조회
		List<MenuDto>  menuList = menuMapper.getMenuList();
		
		//idx로 view에 보여줄 게시글 조회 
		//db에서 가지고 와야함?..
		BoardDto board = boardMapper.getBoard(boardDto);
		if(board.getContent() != null) {
		String content = board.getContent().replace("\n", "<br>");
		board.setContent(content);
		}
		
		
		String menu_id = boardDto.getMenu_id();
		
		ModelAndView mv = new ModelAndView();
		mv.addObject("menuList" ,menuList);
		mv.addObject("menu_id", menu_id);
		mv.addObject("board" ,board);
		mv.setViewName("board/view");
		return mv;
	}
	
	
	
	// /Board/Delete/MENU01/10
	@GetMapping("/Delete/{menu_id}/{idx}")
	public ModelAndView delete(BoardDto boardDto) {
		
		//idx 삭제
		boardMapper.deleteBoard(boardDto);
		
		String menu_id = boardDto.getMenu_id();
		// 목록페이지로 이동
		ModelAndView mv = new ModelAndView();
		mv.setViewName("redirect/Board/List?menu_id=" + menu_id);
		return mv;
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
}
