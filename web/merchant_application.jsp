
<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/24
  Time: 16:47
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/information-modal.css">
    <script src="scripts/information.js"></script>
</head>
<body>
<% String logo = (String) session.getAttribute("logoPath");%>
<div id="merchantApplicationModal" class="modal">
    <div class="modal-content">
        <div class="header">
            <span class="warning-icon" >!</span>
            <h2>申请成为商家</h2>
            <span class="merchant-close" >&times;</span>
        </div>

        <form action="${pageContext.request.contextPath}/merchant" method="post">

            <div class="logo-form-group" id="logo">
                <img src="<%=logo%>" class="logo" alt="Logo"  >
                <input type="file" id="logo-input" name="logoPath" style="display:none;">
                <input type="hidden" id="logoSrc" name="logoSrc" value="<%=logo%>">
            </div>

            <div class="form-group">
                <label for="shopName">店铺名称:</label>
                <input type="text" name="shopName"  required />
            </div>

            <div class="form-group">
                <label for="contactName">联系人姓名:</label>
                <input type="text" name="contactName" required />
            </div>

            <div class="form-group">
                <label for="contactPhone">联系人电话:</label>
                <input type="text" name="contactPhone" required />
            </div>

            <div class="form-group">
                <label for="shippingName">发货姓名:</label>
                <input type="text" name="shippingName" required />
            </div>

            <div class="form-group">
                <label for="shippingPhone">发货电话:</label>
                <input type="text" name="shippingPhone" required />
            </div>

            <div class="form-group">
                <label for="shippingAddress">发货地址：</label>
                <textarea name="shippingAddress" rows="2" required></textarea>
            </div>

            <div class="form-group">
                <label for="description">店铺描述：</label>
                <textarea name="description" rows="2" required></textarea>
            </div>

            <div class="form-group submit-row">
                <input type="submit" value="提交" />
            </div>
        </form>
    </div>
</div>
</body>
</html>
