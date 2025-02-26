<%@ page import="java.net.URLDecoder" %>
<%@ page import="java.nio.charset.StandardCharsets" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>登录</title>
    <link rel="stylesheet" href="styles/my-modal.css">
</head>
<body>

<%
    String errorLogin=(String) request.getAttribute("errorLoginPrompt");
    if(errorLogin!=null){
%>
<div id="loginPrompt" class="Prompt">
    <%= errorLogin %>
</div>
<%
    }
    String account = "";
    String password = "";
    Cookie[] cookies = request.getCookies();
    request.setCharacterEncoding("utf-8");
    if (cookies != null) {
        for (Cookie c : cookies) {
            if (c.getName().equals("accountCookie")) {
                account = URLDecoder.decode(c.getValue(), StandardCharsets.UTF_8);
            } else if (c.getName().equals("passwordCookie")) {
                password = URLDecoder.decode(c.getValue(), StandardCharsets.UTF_8);
            }
        }
    }
%>

<!-- 登录弹窗 -->
<div id="loginModal" class="modal">
    <div class="modal-content">
        <div class="header">
            <h2>登录</h2>
            <span class="login-close" >&times;</span>
        </div>
        <!-- 登录表单 -->
        <form action="${pageContext.request.contextPath}/login" method="post">
            <div class="form-group">
                <label for="login_account">账号：</label>
                <input type="text" name="login_account" id="login_account" value="<%= account %>" required />
            </div>
            <div class="form-group">
                <label for="login_password">密码：</label>
                <input type="password" name="login_password" id="login_password" value="<%= password %>" required />
            </div>
            <div class="input-group">
                <label for="savePassword">是否记住密码：</label>
                <input type="checkbox" id="savePassword" name="savePassword" <%= request.getAttribute("savedUsername") != null ? "checked" : "" %> />
            </div>
            <input type="hidden" name="redirectTo" id="redirectTo" value="" />
            <input type="hidden" name="productId" id="productId" value="" />
            <div class="form-group submit-row">
                <input type="submit" value="登录" />
            </div>


        </form>
        <span>未注册账号？ <a id="register-btn" >注册</a></span>



    </div>
</div>


</body>
</html>