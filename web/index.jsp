<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>首页</title>
</head>
<body>
<%
  request.setAttribute("currentPage", "index");
  RequestDispatcher dispatcher = request.getRequestDispatcher("footer.jsp");
  dispatcher.include(request, response);
%>
</body>
</html>