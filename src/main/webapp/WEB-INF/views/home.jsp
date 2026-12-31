<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="/css/common.css" rel="stylesheet">
<link rel="icon" type="image/png" href="/images/favicon.ico">
</head>
<body>
   <main>
   <h2>home</h2>
   <a href="/test">test</a><br>
   
   <a href="/Menus/List">메뉴 목록</a><br>
   <a href="/Menus/WriteForm">메뉴 추가</a><br>
   <a href="/Menus/WriteForm2">메뉴 추가2</a><br>
   <br>
   
   <a href="/Users/List">사용자 목록</a><br>
   <a href="/Users/WriteForm">사용자 추가</a><br>
   
   <a href="/dupIdCheck/admin"> admin아이디 중복체크</a><br>
   <a href="/dupIdCheck/abc"> abc아이디 중복체크</a><br>
   
   <a href="/dupIdCheck2/ADMIN"> ADMIN아이디 중복체크2</a><br>
   <a href="/dupIdCheck2/abc"> abc아이디 중복체크2</a><br>
   
   <a href="/Board/List?menu_id=MENU01"> 게시글 목록</a><br>
   <a href="/Board/WriteForm?menu_id=MENU01"> 게시글 추가</a><br>
   <!-- 시작점은 우리가 정해줘야함(Menu_id=MENU01) -->
   
   
   
   </main>
   
   
   
</body>
</html>