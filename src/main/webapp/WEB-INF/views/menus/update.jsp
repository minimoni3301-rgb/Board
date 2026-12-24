<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="/css/common.css" rel="stylesheet">
<style>
td:first-child {
  text-align: center;
  font-weight: bold;
  padding : 10px 5px;
}

input[value="등록"] {
  padding : 0px 10px;
}


input[type="text"] {
   width:300px;
}

</style>
</head>
<body>
<%-- 이 파일은 사용자가 새 메뉴 정보를 입력해서 '등록'버튼을 누르면
<form> 형태로 싸서 /Menus/Write로 배달하는 입력양식 --%>
   <main>
      <h2>메뉴 수정</h2>
      <form action ="/Menus/Update" method="GET">
      <table>
        <tr>
           <td>메뉴 아이디</td>
           <td><input type="text" name="menu_id" value="${menu.menu_id}" readonly /></td>
           <%-- 아직 사용자가 키보드를 건드리기 전에기 때문에 value는 처음 화면을 켰을때 나타나는 값으로
           수정된 데이터가 아닌 db에서 가지고온 원래 (수정 전) 데이터이다. --%>
        </tr>
        <tr>
           <td>메뉴 이름</td>
           <td><input type="text" name="menu_name" value="${menu.menu_name}"></td>
        </tr>
        <tr>
           <td>메뉴 순서</td>
           <td><input type="number" name="menu_seq" value="${menu.menu_seq}"></td>
        </tr>
        <tr>
           <td colspan="2">
            <%-- 가로로 칸2개를 합쳐서사용 : colspan --%>
              <input type="submit" value="등록">
           </td>
        </tr>
       
     
      </table>
       </form>
   
   </main>
</body>
</html>