<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>   


     
      <table id="menu">
        <tr>
          <c:forEach var="menu" items="${ menuList }">
          <td>
          <a href="/Board/List?menu_id=${menu.menu_id}">
          <!-- menu.menu_id 위에있는 var="menu"의 menu_id  -->
          
          ${menu.menu_name }
          </a>
          </td>
          </c:forEach>
       </tr>
        
    
      </table>
      <!-- ${menu.menu_id} 여기는 내가 눌러서 채워지는 게 아니라 순서대로 매겨져서 
      이미 만들어져있다. 만들어진걸 내가 누르면 그 꼬리표대로 날아가는것 -->