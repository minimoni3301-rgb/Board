package com.green.board.menus.mapper;

import java.util.List;
import org.apache.ibatis.annotations.Mapper;
import com.green.board.menus.dto.MenuDto;



@Mapper
public interface MenuMapper {
	
	void          insertMenu(MenuDto menuDto);
	//컨트롤러가 dto 상자를 인터페이스에 밀어넣기
	//인터페이스는 같은 이름을 가진 xml파일로 이 상자를 전달
	
       List<MenuDto> getMenuList();
    //돌려줄결과물 : 
}

//인터페이스 안에서의 매서드는 {} 중괄호가 없어야하고
//class 안의 매서드는 반드시 중괄호가 있어야한다. 