```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.util.*,com.sist.dao.*"%>

<%
    String strPage = request.getParameter("page");

    if(strPage == null)
        strPage = "1";

    int curpage = Integer.parseInt(strPage);

    FoodDAO dao = FoodDAO.getInstance();

    List<FoodBean> list = dao.foodListData(curpage);
    int totalpage = dao.foodTotalPage();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>맛집 목록</title>

<link rel="stylesheet" href="../css/card2.css">

</head>
<body>

<div class="wrap">

    <div class="header">
        <div>
            <span class="sub-title">FOOD & RESTAURANT</span>
            <h2>오늘의 맛집</h2>
            <p>맛있는 음식과 특별한 공간을 만나보세요.</p>
        </div>
    </div>

    <div class="container">

    <%
        for(FoodBean vo : list)
        {
    %>

        <div class="card">

            <div class="image-box">
                <img src="<%=vo.getPoster()%>" alt="<%=vo.getName()%>">
            </div>

            <div class="content">

                <span class="category"><%=vo.getType()%></span>

                <h3><%=vo.getName()%></h3>

                <a href="#" class="btn">
                    자세히 보기 →
                </a>

            </div>

        </div>

    <%
        }
    %>

    </div>

    <div class="pagination">

        <a href="food_list2.jsp?page=<%=curpage > 1 ? curpage-1 : curpage%>"
           class="page-btn">
            이전
        </a>

        <span class="page-info">
            <strong><%=curpage%></strong>
            / <%=totalpage%> PAGE
        </span>

        <a href="food_list2.jsp?page=<%=curpage < totalpage ? curpage+1 : curpage%>"
           class="page-btn">
            다음 →
        </a>

    </div>

</div>

</body>
</html>
```