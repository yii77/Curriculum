<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<link rel="stylesheet" type="text/css" href="styles/merchant_footer.css">
<div id="footer">
    <a href="merchant_order.jsp" class="${currentPage == 'merchant_order' ? 'active' : ''}">订单</a>
    <a href="merchant_message.jsp" class="${currentPage == 'merchant_message' ? 'active' : ''}">消息</a>
    <a href="merchant_my.jsp" class="${currentPage == 'merchant_my' ? 'active' : ''}">我的</a>
</div>