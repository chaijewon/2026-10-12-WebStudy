package com.sist.dao;
/*
 *     DBCP => DataBase Connection Pool 
 *                                ------ Connection객체 저장 장소 
 *     => 장점 
 *        1) 미리 Connection 연결된 상태 => 연결에 소모되는 시간을 줄일 수 있다 
 *           => 속도가 빠르다 
 *        2) Connection을 제한할 수 있다 => Connection 관리가 쉽다
 *        3) 웹프로그램에 쉽게 무너지지 않는다 
 *        4) 모든 웹 프로그램의 기본이 된다 
 *        5) 사용후에 재사용이 가능하다 
 *        6) 데이터베이스 정보를 서버안에 저장 => 보안 뛰어나다 
 *     => 동작 
 *        1) 사용자가 Connection 요청 
 *           => POOL에 저장된 Connection을 빌려준다 
 *        2) 사용자가 사용한다 
 *           => SQL 
 *        3) 사용후에 Connection을 POOL로 반환 
 *        
 *        
 *        매번 Connection의 새로운 객체 생성  
 *        저장된 Connection 객체의 주소 이용 
 *      
 */
import java.util.*;
import java.sql.*;
import javax.naming.*;
import javax.sql.*;
public class BoardDAO {
   private Connection conn;// POOL안에 있는 Connection객체의 주소값 받기 
   private PreparedStatement ps;
   private static BoardDAO dao;
   
   // POOL안에 Connection 객체 가지고 오기 
   public void getConnection()
   {
	   try
	   {
		   // JNDI => 탐색기와 동일하게 이름으로 제공
		   Context init=new InitialContext();
		   Context c=(Context)init.lookup("java://comp/env");
		   DataSource ds=(DataSource)c.lookup("jdbc/oracle");
		   // 저장 
		   conn=ds.getConnection();
	   }catch(Exception ex)
	   {
		   ex.printStackTrace();
	   }
   }
   // POOL안으로 반환 => 재사용 
   public void disConnection()
   {
	   try
	   {
		   if(ps!=null) ps.close();
		   if(conn!=null) conn.close();
	   }catch(Exception ex) {}
   }
   // 싱글턴 
   public static BoardDAO getInstance()
   {
	   if(dao==null)
		   dao=new BoardDAO();
	   return dao;
   }
   
   // 기능 
   // 1. 목록 SELECT 
   //     결과값 => 브라우저에 출력 대상    사용자가 요청값 
   /*
    *   게시물 한개 => BoardVO 
    *   게시물 여러개 => List<BoardVO>
    */
   public List<BoardVO> boardListData(int page)
   {
	   List<BoardVO> list=
			   new ArrayList<BoardVO>();
	   try
	   {
		   // 1. Connection 빌리기 
		   getConnection();
		   // 2. SQL 제작 
		   String sql="SELECT no,subject,name,regdate,hit ";
				     
		   // 3. 오라클 전송 
		   // 4. 실행 결과를 가지고 온다 
		   // 5. List에 담기 
	   }catch(Exception ex)
	   {
		   // 오류 체크 
		   ex.printStackTrace();
	   }
	   finally
	   {
		   // 반환 => 재사용 목적 
		   disConnection();
	   }
	   return list;
   }
   // 1-1. 총페이지 SELECT
   // 2. 글쓰기  INSERT
   // 3. 상세보기 SELECT
   // 4. 수정  UPDATE
   // 5. 삭제  DELETE 
   /////////////////////////// C(INSERT)R(SELECT)U(UPDATE)D(DELETE)
   
}






