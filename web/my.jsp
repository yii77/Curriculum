<%@ page import="jakarta.servlet.*" %>
<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/21
  Time: 17:17
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/my.css">
    <script src="scripts/my.js"></script>
</head>
<body>
<%--判断用户是否登录，如果登录，获取头像和昵称--%>
<%
    Object userId = session.getAttribute("userId"); // 假设 session 中的 Curriculum 存储了用户信息
    Object nickname = session.getAttribute("nickname");
    Object avatarPath = session.getAttribute("avatarPath");
%>

<%--输出提示语句--%>'
<%
    String errorLogin=(String) request.getAttribute("errorLoginPrompt");
    if(errorLogin!=null){
%>
        <div id="loginPrompt" class="Prompt">
            <%= errorLogin %>
        </div>
<%
    }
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
        System.out.println("3");
%>
        <div id="registerPrompt" class="Prompt">
            <%= registerPrompt %>
        </div>
<%
    }
%>

<div class="user-info">
    <% if (userId == null) { %>
    <!-- 未登录 -->
    <img src="<%= "styles/avatars/default-avatar.jpg" %>"  class="avatar" alt="默认头像">
    <div class="message">
        <p>未登录，现在去登录~</p>
    </div>
    <button id="login-btn" class="btn" >登录</button>
    <% } else { %>
    <!-- 已登录 -->
    <img src="<%= avatarPath %>"  class="avatar" alt="默认头像">
    <div class="message">
        <p><%= nickname %></p>
    </div>
    <button class="btn" onclick="window.location.href='information.jsp';">更多</button>
    <% } %>
</div>

<%@ include file="login.jsp" %>
<%@ include file="register.jsp" %>

<%
    request.setAttribute("currentPage", "my");
    RequestDispatcher dispatcher = request.getRequestDispatcher("footer.jsp");
    dispatcher.include(request, response);
%>
</body>
</html>
