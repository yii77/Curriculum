<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<link rel="stylesheet" type="text/css" href="styles/footer.css">
<div id="footer">
        <a href="index.jsp" class="${currentPage == 'index' ? 'active' : ''}">主页</a>
        <a href="message.jsp" class="${currentPage == 'message' ? 'active' : ''}">消息</a>
        <a href="cart.jsp" class="${currentPage == 'cart' ? 'active' : ''}">购物车</a>
        <a href="my.jsp" class="${currentPage == 'my' ? 'active' : ''}">我的</a>
</div>