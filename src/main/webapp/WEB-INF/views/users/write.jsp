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

.red {
  color : red;
  font-weight: bold;
}

.green{
  color : green;
  font-size : 8px;
  font-weight: bold;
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
           <td><span class="red">*</span> 사용자 아이디</td>
            <td class="usersid">
             <input type="text" name="userid" >
             <input type="button" value="중복확인" id="dupidcheck"><br>
             <input type="button" value="중복확인2" id="dupidcheck2"><br>
             <span id="msg"></span>
            </td>
        </tr>
        <tr>
           <td><span class="red">*</span> 비밀번호</td>
           <td><input type="password" name="passwd" id="pwd1"></td>
        </tr>
        <tr>
           <td><span class="red">*</span> 비밀번호 확인</td>
           <td><input type="password" id="pwd2" ></td>
        </tr>
        <!-- id는 자바 스크립트에서 두개가 맞는지 확인하고 서버로 보내기위해 설정 -->
        
        <tr>
           <td><span class="red">*</span> 사용자 이름</td>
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