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
</head>
<body>
<div id="operateAddressModal" class="modal">
    <div class="modal-content">
        <div class="header">
            <h2>地址修改</h2>
            <span class="operate-close" >&times;</span>
        </div>

        <form action="${pageContext.request.contextPath}/add_address" method="post">
            <div class="form-group">
                <label for="name">姓名：</label>
                <input type="text" name="name"  required />
            </div>
            <div class="form-group">
                <label for="phone">电话号码：</label>
                <input type="text" name="phone" required />
            </div>
            <div class="form-group">
                <label for="address">地址：</label>
                <textarea name="address" rows="4" required></textarea>
            </div>
            <div class="form-group special-submit-row">
                <input type="submit" value="删除" name="delete"/>
                <input type="submit" value="修改" name="modify"/>
            </div>
            <input type="hidden" name="addressIndex" class="addressIndex" />
        </form>
    </div>
</div>
</body>
</html>

