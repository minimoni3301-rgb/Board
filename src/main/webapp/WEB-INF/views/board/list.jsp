<%@page import="jakarta.servlet.jsp.tagext.Tag"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>메뉴 목록</title>
<link href="/css/common.css" rel="stylesheet">
<link rel="icon" type="image/png" href="/images/favicon.ico">
<style>
 td {
  text-align: center;
  font-size: 15px;
 }
 tr:first-child {
 background-color: gray;
 font-weight: bold;
  td {
   border-color:white;
  }
 }

td[colspan="5"] {
   text-align: right;
}

</style>



</head>
<body>
   <main>
     <!-- 메뉴 리스트 -->
     <%@include file="/WEB-INF/include/menus.jsp" %>  
        
    
   
      
      <!-- 게시물 목록 -->
      <!-- 달러 중괄호를 쓰면 null일때 아무것도 안 찍는다. -->
      <h2>${menu_id}게시판</h2>
      
      <table id="table">
       <tr>
          <th>번호</th>
          <th>제목</th>
          <th>작성자</th>
          <th>날짜</th>
          <th>조회수</th>
       </tr>
       <tr>
          <td colspan="5">
            <a href="/Board/WriteForm?menu_id=${menu_id}">새 개시물 추가</a>
            &nbsp;&nbsp;&nbsp;<a href="/">HOME</a>
          </td>
       </tr>
       
       <c:forEach var="board" items="${ boardList }">
       <tr>
          <td>${ board.idx    }</td>
          <td>
            <a href="/Board/View?menu_id=${menu_id}&idx=${board.idx}">
            ${ board.title  }
            </a>
          </td>
          <td>${ board.writer }</td>
          <td>${ board.regdate}</td>
          <td>${ board.hit    }</td>
       </tr>
      </c:forEach>
      <!-- 웹은 페이지가 바뀔때마다 이전 페이지 기억을 잃어버리기 때문에
      해당 정보가 계속 필요하다면 달고 다녀야한다.  -->
      
      </table>
      
   </main>
</body>
</html>