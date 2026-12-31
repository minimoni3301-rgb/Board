<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %> 
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Bootstrap demo</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65" crossorigin="anonymous">
<title>Insert title here</title>

<link href="/css/common.css" rel="stylesheet">
<link rel="icon" type="image/png" href="/images/favicon.ico">

<script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.11.6/dist/umd/popper.min.js" integrity="sha384-oBqDVmMz9ATKxIep9tiCxS/Z9fNfEXiDAYTujMAeBAsjFuCZSmKbSSUnQlmh/jp3" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.min.js" integrity="sha384-cuYeSxntonz0PPNlHhBs68uyIAVpIIOZZ5JqeqvYYIcEL727kskC66kF92t6Xl2V" crossorigin="anonymous"></script>
<style>

#table{
 
 margin-bottom: 150px;
} td {
   text-align: center;
   border : 1px solid silver;

   &:nth-of-type(1) {
     width: 150px;
     background-color: #aaa;
     color : white;
   }
   &:nth-of-type(2) {
     width: 250px;
   }
   &:nth-of-type(3) {
     width: 150px;
     background-color: #aaa;
     color : white;
   }
   &:nth-of-type(4) {
     width: 250px;
   }

}
}



</style>
</head>
<body>
<%-- 이 파일은 사용자가 새 메뉴 정보를 입력해서 '등록'버튼을 누르면
<form> 형태로 싸서 /Menus/Write로 배달하는 입력양식 --%>
   <main>
   
      <!-- 메뉴 리스트 -->
     <%@include file="/WEB-INF/include/menus.jsp" %>     
   
      <h2>${menu_id} 게시글 보기</h2>
     
      <table>
     
        <tr>
           <td>글번호</td>
           <td>${board.idx}</td>
           <td>조회수</td>
           <td>${board.hit}</td>
        </tr>
         <tr>
           <td>작성자</td>
           <td>${board.writer}</td>
           <td>작성일</td>
           <td>${board.regdate}</td>
        </tr>
        <tr>
           <td>제목</td>
           <td colspan="3">${ board.title }</td>
        </tr>
        <tr>
           <td>내용</td>
           <td colspan="3">${ board.content }</td>
        </tr>
        
     
        <tr>
   <td colspan="4">
      <a href="/Board/WriteForm?menu_id=${menu_id}" 
         class="btn btn-primary">새 게시글 쓰기</a>
      <a href="/Board/UpdateForm?menu_id=${menu_id}&idx=${board.idx}" 
         class="btn btn-success">수정</a>
      <a href="/Board/Delete?menu_id=${menu_id}&idx=${board.idx}" 
         class="btn btn-danger">삭제</a>
      <a href="/Board/List?menu_id=${menu_id}" 
         class="btn btn-info">목록</a>
      <a href="/" class="btn btn-warning">HOME</a>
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
    //- form action이 발생할 때 (submit 이벤트가 발생될 때 )
    const formEl   = document.querySelector('form')
    const useridEl = document.querySelector('[name="userid"]')
    const pwd1El   = document.querySelector('#pwd1')
    const pwd2El   = document.querySelector('#pwd2')
    const usernameEl = document.querySelector('[name="username"]')
    const dupidcheckEl   = document.querySelector('#dupidcheck')
    const dupidcheck2El  = document.querySelector('#dupidcheck2')
    const msgEl          = document.querySelector('#msg')
   
    let   checkok  = true;  //등록버튼
    let   checkDup = false; //중복확인 버튼
    let   Dupok    = false;
    
    
    
    
    //중복확인 버튼 클릭
    dupidcheckEl.onclick = function() {
    	checkDup = true
    //비동기로 id를 oracle에 조회	
    let url = '/dupIdCheck/' + useridEl.value  //RestController의 주소 
    fetch(url)
    	.then(response => response.text())
    	.then( data => {
    		console.log(data)
    	  msg.innerHTML = data;
    	})
    	.catch(error => console.log(error))
    }
    
    //중복확인2 클릭
     dupidcheck2El.onclick = function() {
    	 
    	    //비동기로 id를 oracle에 조회 
    	    let url = '/dupIdCheck2/' + useridEl.value  //RestController의 주소 
    	    fetch(url)
    	       .then(response => response.json())
    	       .then(user     => { //사용 불가능
    	    	   console.log(user)
    	    		 msgEl.innerHTML = '<b class="red">사용 불가능 아이디</b>'
    	    		 checkDup = false;
    	       })
    	        .catch(error =>{ //사용 가능
    	        console.log(error)
    	        msg = '<b class="green">사용 가능 아이디</b>'
    	        msgEl.innerHTML = msg;
    	        checkDup = true;
    	        })
    	 
    	 
    }
    
    //중복확인에서 true를 받은 후 등록버튼을 누르기 전에 아이디를 바꾸는 사용자 막기
    
    useridEl.addEventListener('input', function() {
    	 checkDup = false
    	msgEl.innerHTML = '';
    })
    
    
    
    // submit 클릭
    formEl.addEventListener('submit', function(e) {
    	 checkok = true; // 사용자가 다시 수정 후 등록을 클릭했을 때 통과시킬 수 있도록
    	//아이디 입력
    	if( useridEl.value.trim().length < 3 || 
    			useridEl.value.trim().length >12    ){
    		alert('아이디는 3~12자리 사이로 입력하세요.')
    		checkok = false;
    	}
    
    	//비밀번호 입력
    	if( pwd1El.value.trim().length == 0    ){
    	        alert('비밀번호를 입력하세요.')
    	        pwd1El.focus()
    	        checkok = false;
    	      }
      
    	//비밀번호 확인 입력
    	if( pwd2El.value.trim().length == 0    ){
            alert('비밀번호 확인을 입력하세요.')
            pwd2El.focus()
            checkok = false;
          }
    	//비밀번호 == 비밀번호 확인
    	if( pwd1El.value.trim() != pwd2El.value.trim()   ){
            alert('비밀번호를 확인하세요.')
            checkok = false;
          }
    	
    
    	//이름체크
    	if( usernameEl.value.trim().length == 0    ){
            alert('이름을 입력하세요.')
            usernameEl.focus()
            checkok = false;
          }
    	
    	//중복확인 성공 체크
    	if (checkDup == false) {
    		alert('중복 확인을 해주세요.')
    		checkok = false;
    		
    	}
    	
    	if(checkok== false) {
    		e.preventDefault();
    		e.stopPropagation();
    	}
    	
    })
    	//e.preventDefault()
    	//e.stopPropagation()
    	//위 두개는 주로 세트로 같이쓴다.
   
   
   </script>
</body>
</html>