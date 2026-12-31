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
      <h2>메뉴 목록</h2>
      <table>
        <tr>
          <td>menu_id</td>
          <td>menu_name</td>
          <td>menu_seq</td>
          <td>삭제</td>
          <td>수정</td>
        </tr>
      
        <tr>
          <td colspan="5">
             <a href="/Menus/WriteForm">새메뉴 추가</a> 
             <a href="/Menus/WriteForm2">새메뉴 추가2</a>
          </td>
        </tr>
        
        <!--list.jsp가 model로 전달받은 menuList를 사용하는 방법은 아래와 같다. -->
        <!--JSP 포문은 아래와 같은 형태만 사용함  -->
        <c:forEach var="menu" items="${menuList}">
         <tr>
           <td>${menu.menu_id  }</td>
           <td>${menu.menu_name}</td>
           <td>${menu.menu_seq }</td>
           <td><a href="/Menus/Delete?menu_id=${menu.menu_id}">삭제</a></td>
           <td><a href="/Menus/UpdateForm?menu_id=${menu.menu_id}">수정</a></td>
        </tr>
        </c:forEach>
      
      </table>
   </main>
</body>
</html>