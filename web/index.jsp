<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>首页</title>
</head>
<body>

<div class="search-bar">
  <input type="text" id="searchInput" placeholder="搜索商品...">
  <button id="searchButton">搜索</button>
</div>

<div class="category-bar" id="categoryBar">
  <button class="category-button " data-id="all">全部</button>

</div>
<%
  request.setAttribute("currentPage", "index");
  RequestDispatcher dispatcher = request.getRequestDispatcher("footer.jsp");
  dispatcher.include(request, response);
%>
</body>
</html>