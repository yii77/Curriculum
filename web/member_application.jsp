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
    <div id="memberApplicationModal" class="modal">
        <div class="modal-content">
            <div class="header">
                <h2>申请成为会员</h2>
                <span class="member-close" >&times;</span>
            </div>

            <form action="${pageContext.request.contextPath}/address" method="post">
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
                <div class="form-group submit-row">
                    <input type="submit" value="提交" />
                </div>
            </form>
        </div>
    </div>
</body>
</html>
