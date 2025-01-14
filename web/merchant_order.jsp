<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/29
  Time: 19:16
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
</head>
<body>
<%
    request.setAttribute("currentPage", "merchant_order");
    RequestDispatcher dispatcher = request.getRequestDispatcher("merchant_footer.jsp");
    dispatcher.include(request, response);
%>
</body>
</html>
