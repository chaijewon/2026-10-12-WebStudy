<%--
     Chapter 01 => 웹 프로그램의 이해
     개념 / 동작 원리 / 간단 예제 / 핵심 정리 
      
     웹 동적 콘텐츠  17page 
     -----------
     1. 웹의 동작 
        클라이언트 / 서버 구성 
        | 브라우저   | 웹서버 / 톰캣 
        
              1) 웹페이지 요청 : URL의 마지막은 반드시 파일명이 존재해야 된다
       브라우저 ---------------> 웹서버 
                  인터넷       요청 파일 목록 => 없는 경우 404
              <---------------
                    2) 서버 응답 
              | 전송시에 <html>을 전송한다  : JSP / Servlet HTML로 변환 
                       -----------
                       브라우저에서 바로 실행       
       클라이언트   서버로 서비스 요청  = 브라우저  
       서버        요청 처리후 응답   = 웹서버 (아파치 , IIS ...)
                                   톰캣 / 레진 ...
       요청 (request) : 클라이언트가 보내는 데이터 
       응답 (response) : 서버에서 클라이언트로 결과물 
       HTTP   클라이언트 / 서버가 통신하는 규칙 (프로토콜)
     2) 동작 과정 
                 1.클라이언트 (브라우저)
                     사용자가 index.jsp 요청 => 주소창
                 2.웹 서버(톰캣) => 50명 정도 수용할 수 있는 웹 서버를 가지고 있다
                   => 스프링 부트에서는 내장 톰캣을 사용한다 
                 3. index.jsp 찾는다 
                    | java파일로 변환 => index_jsp.java
                    | index_jsp.java => 컴파일 => index_jsp.class 
                    | 인터프리터 => .class 한줄씩 읽어서 출력 
                    | 메모리에 out.write() 출력 => html 
                 4. 저장된 메모리의 HTML을 읽어서 브라우저에 출력한다   
                    ** 브라우저는 HTML/XML/JSON만 실행이 가능 
            요청 : http://localhost:8080/index.jsp 
                                        ---------
            *** 브라우저는 JSP코드를 직접 실행 할 수 없다 
                        ------- 컴파일 => 메모리 HTML만 저장 => 톰캣 
                        톰캣 : WAS (Web Application Server)
     19page 
     3) 정적페이지 / 동적페이지 
        HTML/CSS  JavaScript/JSP/Servlet 
        
        정적페이지 
          미리 작성된 HTML파일을 그대로 클라이언트에 전달 
          특징) 
               HTML 파일을 그대로 출력 
               사용자에 따라 내용이 자동으로 변경되지 않는다 (한번=>소스 변경) 
               서버실행이 없어도 실행된다 
               HTML / CSS 
        동적페이지 
          사용자의 요청에 따라 데이터를 변경해서 실행이 가능 
          특징) 
              사용자에 따라 결과값이 달라진다 : 검색 
              데이터베이스 연동이 가능 
              Java프로그램을 실행할 수 있다 
              JSP / Servlet / JavaScript
      4) JSP란 무엇인가? 
         1. 개념 
            JSP (Java Server Page) 
            = Java기반으로 서버에서 동적 페이지를 생성하는 기술 
            = HTML안에서 Java 코드 작성해서 사용자에게 보여줄 웹 페이지를 만드는 기술
         
         2. JSP 시작 
            page : 지시자 => 파일에 대한 정보 
                   contentType="text/html; charset=UTF-8"
                   => 브라우저에 HTML을 전송한다 
                   => JSP => HTML
                   => text/xml XML , text/plain : JSON
                   => 문자셋 => charset=UTF-8 : 한글 깨짐 방지 
                           => EUC-KR (OLD)
            JSP의 기본 문법 
            => 자바 코딩 
            <%@  %> : 지시자 => JSP 페이지 설정 
                      ***page : 파일 정보 
                      include : 특정영역에 다른 JSP를 첨부 
                      ***taglib : 자바문법 => 태그로 설정 
                      <%
                          for(int i=1;i<=10;i++)
                          {
                             if(i%2==0)
                             {
                      %>
                                 <h1>짝수입니다</h1>
                      <%
                             }
                             else
                             {
                       %>
                                 <h1>홀수입니다</h1>
                       <%
                             }
                          }
                      %>
                      
                      JSTL
                      <c:forEach var="i" begin="1" end="10">
                         <c:if test="i%2==0">
                           <h1>짝수입니다</h1>
                         </c:if>
                         <c:else>
                            <h1>홀수입니다</h1>
                         </c:else>
                      </c:forEach>
            <%  %> : 기본 문법 적용 => 일반 자바 코드 = 스크립트릿 
            <%!  %> : 메소드 정의 / 멤버 변수 설정 = 선언문 
            <%= %> : 결과값을 화면 출력  = 표현식 
            ---------------------- 자바와 HTML을 구분시 사용 
      5) JSP 실행 원리 
         => JSP는 내부적으로 Servlet으로 변환되서 실행 
                hello.jsp 
                   |------------------------
                hello_jsp.java : 
                   | 컴파일 ========= javac
                hello_jsp.class
                   | 인터프리터 ======= java
                 실행결과를 메모리에 저장 
                   |
                브라우저 읽어서 출력 ------------  톰캣 
         실행 => hello.jsp 
                   |
               hello_jsp.java 존재여부 
                   |
            ---------------------
            |                   | 
           존재                 미존재 
            |                   |
          컴파일                파일 생성후 컴파일 
      6) JSP의 특징 
         1. 자바를 사용한다 
         2. HTML + Java 
         3. 데이터베이스 연동이 가능 
      7) Servlet 기반 동작 
         JSP는 내부적으로 Servlet 으로 변환 
         => 웹 브라우저에서 전달된 요청을 받아서 Java코드로 처리하는 기술 
         주요 구성 요소 
         HttpServlet : Servlet의 기본 클래스 
                       상속을 받아서 처리
         doGet   : GET 요청시 처리하는 메소드
         doPost  : POST 요청시 처리하는 메소드 
         HttpServletRequest : 클라이언트 요청 정보 
                              IP / PORT / 요청값
         HttpServletResponse : 요청처리후에 HTML을 전송 
                       = HTML
                       = Cookie 
         PrintWriter : 응답된 데이터를 브라우저에서 읽을 수 있게 출력 
         @WebSevlet : URL 매핑 
      8) GET VS POST 
         GET 
           요청 데이터를 URL에 포함해서 전송
           데이터가 노출 => 보안의 문제 
           검색어 / 페이지 번호 / 상세보기 
           <a> , location.href="" , sendRedirect() 
           => doGet()
         POST 
           데이터를 내부 네트워크를 통해서 전송 => 노출이 안된다 
           보안이 필요 (ID , PWD) 
           데이터가 많은 경우 : 글쓰기 , 회원가입 , 업로드 
           <form> ajax , axios 
                  ------------- javascript
      9) Servlet 생명주기 
         1. Servlet 객체 생성 => 톰캣에 의해 생성 
         2. init() : 한번만 실행 
                     환경 설정 파일 읽기 / 멤버변수 초기화 
         3. service() : 요청을 받아서 처리해서 => 응답(HTML)
               | doGet() / doPost()
         4. destory() 
            메모리 해제 => 화면 이동 / 새로고침 
      10)           JSP   / Servlet 
          기본형태   HTML중심  자바중심
          작성방법   HTML+JAVA Java코드
          주요역할   화면 UI    요청 및 로직 처리 
          실행방식   Servlet으로 변환  직접 실행 
          활용      사용자 화면    요청처리 
      ----------------------------------- Chapter 1장 
      Chapter 2장 => 설치 => Java (JDK) / 이클립스 / 톰캣 / 크롬 
      Chapter 3장 웹 애플리케이션 생성 
          1. File -> New -> Dynamic Web Project 
          2. Project Name 입력 
          3. Target Runtime => Tomcat
          4. 종료
       Project명칭 
          |
          |--- src 
                |--- main
                      |---- java => java언어
          |---- src
                 |--- main
                       |---- webapp
                               |---- WEB-INF 
                                        |----- lib : 필요한 라이브러리 : servlet-api.jar
                               |---- 폴더 
                                      |--- 웹 관련 파일 
                                          -----------
                                          html,css,js,jsp,xml... 
      Chapter 4장 JSP/Servlet에서 사용하는 Java 기초
      
 --%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
  <%-- <h1>JSP 시작 !!</h1>
  <%
     // 변수 / 메소드 호출 / 연산 / 제어문 = 무조건 자바문법 
     String msg="Hello JSP!!";
  %>
  <p>
  <%= msg %> --%>
  <h1>Korea Fighting</h1>
</body>
</html>