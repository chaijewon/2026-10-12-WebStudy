<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.sist.dao.*" %>

<%
    // 사용자로부터 페이지 번호 받기
    String strPage = request.getParameter("page");

    if(strPage == null)
        strPage = "1";

    int curpage = Integer.parseInt(strPage);

    // DAO를 이용하여 데이터 가져오기
    BoardDAO dao = BoardDAO.getInstance();

    List<BoardVO> list = dao.boardListData(curpage);
    int totalpage = dao.boardTotalPage();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>자유게시판</title>

<link rel="stylesheet"
 href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">

<link rel="stylesheet"
 href="https://fonts.googleapis.com/css2?family=Noto+Sans+KR:wght@400;500;600;700&display=swap">

<style type="text/css">

body {
    background: #f4f6fa;
    font-family: 'Noto Sans KR', sans-serif;
    color: #333;
}

/* 전체 영역 */
.container {
    margin-top: 60px;
    margin-bottom: 60px;
    max-width: 1100px;
    width: 95%;
}

/* 게시판 카드 */
.board-box {
    background: #fff;
    border-radius: 12px;
    padding: 35px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.05);
}

/* 제목 */
.board-header {
    border-bottom: 1px solid #eee;
    padding-bottom: 25px;
    margin-bottom: 25px;
}

.board-header h3 {
    font-size: 26px;
    font-weight: 700;
    margin: 0 0 10px 0;
    color: #222;
}

.board-header p {
    color: #999;
    font-size: 13px;
    margin: 0;
}

/* 버튼 영역 */
.board-top {
    margin-bottom: 15px;
    overflow: hidden;
}

.board-count {
    color: #888;
    font-size: 13px;
    padding-top: 10px;
}

/* 새 글 버튼 */
.btn-write {
    background: #3867d6;
    color: white;
    border-radius: 5px;
    padding: 9px 18px;
    font-weight: 500;
    border: none;
}

.btn-write:hover {
    background: #2451b8;
    color: white;
}

/* 게시판 테이블 */
.board-table {
    border-top: 2px solid #333;
    margin-bottom: 0;
}

.board-table thead th {
    background: #f8f9fc;
    color: #555;
    font-size: 13px;
    font-weight: 600;
    padding: 16px 10px !important;
    border-bottom: 1px solid #ddd !important;
}

.board-table tbody td {
    padding: 17px 10px !important;
    font-size: 13px;
    color: #777;
    border-bottom: 1px solid #eee !important;
    vertical-align: middle !important;
}

/* 행 마우스 효과 */
.board-table tbody tr:hover {
    background: #f7f9ff;
}

/* 제목 */
.subject {
    color: #333;
    font-weight: 500;
}

.subject:hover {
    color: #3867d6;
    text-decoration: none;
}

/* 페이지 네비게이션 */
.pagination-area {
    text-align: center;
    margin-top: 30px;
}

.pagination-area .pagination {
    margin: 0;
}

.pagination>li>a {
    color: #555;
    border: 1px solid #e5e5e5;
    margin: 0 3px;
    border-radius: 4px;
}

.pagination>li>a:hover {
    background: #3867d6;
    color: white;
    border-color: #3867d6;
}

.pagination>li.active>a {
    background: #3867d6;
    border-color: #3867d6;
    color: white;
}

/* 페이지 정보 */
.page-info {
    color: #999;
    font-size: 12px;
    margin-top: 15px;
}

/* 반응형 */
@media(max-width: 768px) {

    .container {
        margin-top: 20px;
        padding: 0;
    }

    .board-box {
        padding: 18px 12px;
    }

    .board-header h3 {
        font-size: 22px;
    }

    .board-table {
        font-size: 12px;
    }

    .board-table th,
    .board-table td {
        white-space: nowrap;
    }

}

</style>
</head>

<body>

<div class="container">

    <div class="board-box">

        <!-- 게시판 제목 -->
        <div class="board-header">

            <h3>
                <span class="glyphicon glyphicon-list-alt"></span>
                자유게시판
            </h3>

            <p>
                자유롭게 의견을 나누고 소통할 수 있는 공간입니다.
            </p>

        </div>

        <!-- 상단 버튼 -->
        <div class="board-top">

            <div class="pull-left board-count">
                전체 게시글
                <strong><%=dao.boardTotalPage() > 0 ? "게시판" : "게시글 없음"%></strong>
            </div>

            <div class="pull-right">

                <a href="insert.jsp" class="btn btn-write btn-sm">
                    <span class="glyphicon glyphicon-pencil"></span>
                    새 글 작성
                </a>

            </div>

        </div>

        <!-- 게시판 목록 -->
        <div class="table-responsive">

            <table class="table board-table">

                <thead>

                    <tr>
                        <th class="text-center" width="10%">번호</th>
                        <th class="text-center" width="45%">제목</th>
                        <th class="text-center" width="15%">작성자</th>
                        <th class="text-center" width="20%">작성일</th>
                        <th class="text-center" width="10%">조회수</th>
                    </tr>

                </thead>

                <tbody>

                <%
                    for(BoardVO vo : list)
                    {
                %>

                    <tr>

                        <td class="text-center">
                            <%=vo.getNo()%>
                        </td>

                        <td>
                            <a href="detail.jsp?no=<%=vo.getNo()%>"
                               class="subject">
                                <%=vo.getSubject()%>
                            </a>
                        </td>

                        <td class="text-center">
                            <%=vo.getName()%>
                        </td>

                        <td class="text-center">
                            <%=vo.getRegdate().toString()%>
                        </td>

                        <td class="text-center">
                            <%=vo.getHit()%>
                        </td>

                    </tr>

                <%
                    }
                %>

                <% if(list == null || list.size() == 0) { %>

                    <tr>
                        <td colspan="5" class="text-center"
                            style="padding:50px !important;">
                            등록된 게시글이 없습니다.
                        </td>
                    </tr>

                <% } %>

                </tbody>

            </table>

        </div>

        <!-- 페이지 이동 -->
        <div class="pagination-area">

            <ul class="pagination pagination-sm">

                <li>
                    <a href="list.jsp?page=<%=curpage > 1 ? curpage-1 : 1%>">
                        &laquo; 이전
                    </a>
                </li>

                <li class="active">
                    <a href="#">
                        <%=curpage%>
                    </a>
                </li>

                <li>
                    <a href="list.jsp?page=<%=curpage < totalpage ? curpage+1 : totalpage%>">
                        다음 &raquo;
                    </a>
                </li>

            </ul>

            <div class="page-info">
                현재 <%=curpage%> 페이지 /
                전체 <%=totalpage%> 페이지
            </div>

        </div>

    </div>

</div>

</body>
</html>
