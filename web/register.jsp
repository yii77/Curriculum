<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/21
  Time: 22:43
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/my-modal.css">
</head>
<body>
<%
    String errorRegisterPrompt=(String) request.getAttribute("errorRegisterPrompt");
    String registerPrompt=(String) request.getAttribute("registerPrompt");
    if(errorRegisterPrompt!=null){
%>
        <div id="registerErrorPrompt" class="Prompt">
            <%= errorRegisterPrompt %>
        </div>
<%
    }
    if(registerPrompt!=null){
%>
        <div id="registerPrompt" class="Prompt">
            <%= registerPrompt %>
        </div>
<%
    }
%>
    <!-- 注册弹窗 -->
    <div id="registerModal" class="modal">
    <div class="modal-content">
        <form action="${pageContext.request.contextPath}/register" method="post">
            <div class="header">
                <span class="hint-icon" >!</span>
                <h2>注册</h2>
                <span class="register-close" >&times;</span>
            </div>
            <div class="form-group">
                <label for="register_account">账号：</label>
                <input type="text" name="register_account" required />
            </div>
            <div class="form-group">
                <label for="register_password">密码：</label>
                <input type="password" name="register_password" required />
            </div>
            <div class="form-group submit-row">
                <input type="submit" value="注册" />
            </div>
            <input type="hidden" name="backTo" id="backTo" value="" />
        </form>
    </div>
    </div>
</body>
</html>
