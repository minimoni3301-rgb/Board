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
  background-color: #888;
  color : white;
}

input[value="등록"] {
  padding : 0px 10px;
}


input[type="text"] ,
input[type="password"],
input[type="email"] {
   width:100%;
}

tr:last-of-type >td {
background-color: white;
}

.usersid input[type="text"] {
  width: 80%;
}



</style>
</head>
<body>
<%-- 이 파일은 사용자가 새 메뉴 정보를 입력해서 '등록'버튼을 누르면
<form> 형태로 싸서 /Menus/Write로 배달하는 입력양식 --%>
   <main>
      <h2>사용자 추가</h2>
      <form action ="/Users/Write" method="POST">
      <%--form 태그는 사용자가 적은 글자 데이터를 실어나르는 택배상자 
      action은 배송지 주소
      method는 배송방식을 말한다.--%>
      <table>
      <%--name은 어떤 칸에 무슨 글자가 들어왔는지 구분하기 위해 반드시 필요
      즉 사용자가 메뉴아이디에 적은 데이터를 menu_id로 포장 --%>
        <tr>
           <td>사용자 아이디</td>
            <td class="usersid">
             <input type="text" name="userid">
             <input type="button" value="중복확인" id="dupidcheck">
            </td>
        </tr>
        <tr>
           <td>비밀번호</td>
           <td><input type="password" name="passwd" id="pwd1"></td>
        </tr>
        <tr>
           <td>비밀번호 확인</td>
           <td><input type="password" id="pwd2" ></td>
        </tr>
        <!-- id는 자바 스크립트에서 두개가 맞는지 확인하고 서버로 보내기위해 설정 -->
        
        <tr>
           <td>사용자 이름</td>
           <td><input type="text" name="username"></td>
        </tr>
        <tr>
           <td>이메일</td>
           <td><input type="email" name="email"></td>
        </tr>
        <tr>
           <td>포인트</td>
           <td>1000</td>
        </tr>
        <tr>
           <td>가입일</td>
           <td><span id="regdate"></span></td>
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
   
   
   <script>
    // 날짜를 조회 출력 - 페이지가 시작될 때
    const regdateEl  = document.querySelector('#regdate')
    regdateEl.innerHTML  =(new Date()).toLocaleString();
    // 한국 글자로 시간 변화하기 (toLocalString), 현재 브라우저가 설정된 국가로 바뀜 
    
    
    //client validation
    // 아이디가 없는가
    // 비밀번호1이 없는가
    // 비밀번호2가 없는가
    
    //비밀번호가 일치해야 db에 저장가능 
    //- form action이 발생할 때 (submit 이벤트가 발생될 때 )
    const formEl   = document.querySelector('form')
    formEl.addEventListener('submit', function(e) {
    	
    	  const pwd1El = document.querySelector('#pwd1')
    	  const pwd2El = document.querySelector('#pwd2')
    	  if (pwd1El.value.trim() != pwd2El.value.trim() ) {
    		  e.preventDefault() //기본동작을 막는다 
    		  alert('비밀번호가 일치하지 않습니다.')
    	  }
    })
   
   
   </script>
</body>
</html>