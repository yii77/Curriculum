<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/29
  Time: 17:55
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/merchant_my.css">
    <script src="scripts/merchant_my.js"></script>
</head>
<body>
<%
    Object userId = session.getAttribute("userId"); // 假设 session 中的 Curriculum 存储了用户信息
    Object shopLogo = session.getAttribute("shopLogo");
    Object shopName = session.getAttribute("shopName");
%>

<div class="special-shop-info">
    <img src="<%= shopLogo %>"  class="shopLogo" alt="Logo">
    <div class="Name">
        <p><%= shopName %></p>
    </div>
</div>

<div class="shop-info-container">
<div class="shop-info">
    <span class="label">店铺信息</span>
</div>

<div class="shop-info" id="category-btn">
    <span class="label">分类管理</span>
</div>

    <div class="shop-info" onclick="window.location.href='merchant_management.jsp';" style="cursor: pointer;">
        <span class="label">商品管理</span>
    </div>

</div>

<%@ include file="category.jsp" %>
<%@ include file="subcategory.jsp" %>
<%@ include file="delete_subcategory.jsp" %>
<%
    request.setAttribute("currentPage", "merchant_my");
    RequestDispatcher dispatcher = request.getRequestDispatcher("merchant_footer.jsp");
    dispatcher.include(request, response);
%>

</body>
</html>
