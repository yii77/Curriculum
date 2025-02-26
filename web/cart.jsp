<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/21
  Time: 17:15
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/cart.css">
    <script src="scripts/cart.js" defer></script>
</head>
<body>

<!-- 购物车内容 -->
<div class="product-list">
    <!-- 这里的商品列表会通过 JS 动态渲染 -->
</div>

<!-- 底部信息和按钮 -->
<div class="buy">
    <div class="select-all">
        <input type="checkbox" id="select-all-checkbox"> 全选
    </div>
    <div class="total-price-display">
        <p>选中的商品总价: ¥<span id="total-price">0.00</span></p>
    </div>
    <form action="${pageContext.request.contextPath}/buy-preview" method="post" id="buyForm">
        <!-- 添加动态生成的商品 ID 和数量字段 -->
        <div id="productIdsContainer" style="display: none"></div>
        <div id="quantitiesContainer" style="display: none"></div>
        <button type="submit" id="buy-button" class="btn-buy">购买</button>
    </form>
</div>


<div id="message-container" class="message-container" style="display: none;">
    <p id="message-text"></p>
</div>

<%@ include file="login.jsp" %>
<%@ include file="register.jsp" %>

<%
    request.setAttribute("currentPage", "cart");
    RequestDispatcher dispatcher = request.getRequestDispatcher("footer.jsp");
    dispatcher.include(request, response);
%>
</body>
</html>
