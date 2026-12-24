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
    //1.돌려줄결과물 : List<MenuDto>
    //2.버튼이름    : getMenuList
    //3. 전달할 재료 : ()   
    // 3번에 넣어서 실행하면 1번 결과물로 만들어 온다.
    // () : 전달할 재료가 없을때는 빈손으로 버튼만 누른다.
    // 버튼을 누르니 연결된 xml로 간다. 
    
    void              deleteMenu(MenuDto menuDto);   
    
    MenuDto              getMenu(MenuDto menuDto);
    // getMenu가 DB에서 찾아온 1줄데이터 전체를 담아서 컨트롤러에 돌려줘야 하기때문에     MenuDto 담음
    
    
    void                 updateMenu(MenuDto menuDto);
    
    void                 insertMenu2(MenuDto menuDto);
}

//인터페이스 안에서의 매서드는 {} 중괄호가 없어야하고
//class 안의 매서드는 반드시 중괄호가 있어야한다. 