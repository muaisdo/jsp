<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %> 

<%
    request.setCharacterEncoding("utf-8");
    
    // 1. 서버/경로 정보
    StringBuffer url = request.getRequestURL();
    String uri = request.getRequestURI();
    String path = request.getContextPath();
    String query = request.getQueryString();
    String remoteAddr = request.getRemoteAddr(); // 변수명 변경

    // 2. 파라미터 정보
    String id = request.getParameter("id");
    String pw = request.getParameter("pw");
    String name = request.getParameter("name");
    String userAddr = request.getParameter("addr"); // 변수명 변경
    
    String[] intros = request.getParameterValues("intro");
    String major = request.getParameter("major");
    String phone = request.getParameter("phone");
%>
<!DOCTYPE html>
<html>
    <head>
        <title>request 객체</title>
    </head>
    <body>
        <h2>요청 정보</h2>
        url 주소 : <%= url %><br>
        uri 주소 : <%= uri %><br>
        컨텍스트경로 : <%= path %><br>
        쿼리값 : <%= query %><br>
        사용자 IP : <%= remoteAddr %><br>
        
        <hr>
        
        <h2>입력값 확인</h2>
        아이디: <%= id %><br>
        접속 경로(관심분야): 
        <% 
            if (intros != null) {
                out.print(String.join(", ", intros)); 
            } else {
                out.print("선택 없음");
            }
        %><br>
    </body>
</html>