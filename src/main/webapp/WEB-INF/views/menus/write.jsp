<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="/css/common.css" rel="stylesheet">
<link rel="icon" type="image/png" href="/images/favicon.ico">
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
      <h2>새 메뉴 추가</h2>
      <form action ="/Menus/Write" method="GET">
      <%--form 태그는 사용자가 적은 글자 데이터를 실어나르는 택배상자 
      action은 배송지 주소
      method는 배송방식을 말한다.--%>
      <table>
      <%--name은 어떤 칸에 무슨 글자가 들어왔는지 구분하기 위해 반드시 필요
      즉 사용자가 메뉴아이디에 적은 데이터를 menu_id로 포장 --%>
        <tr>
           <td>메뉴 아이디</td>
           <td><input type="text" name="menu_id"></td>
        </tr>
        <tr>
           <td>메뉴 이름</td>
           <td><input type="text" name="menu_name"></td>
        </tr>
        <tr>
           <td>메뉴 순서</td>
           <td><input type="text" name="menu_seq"></td>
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