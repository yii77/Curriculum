<%@ page import="java.util.Date" %>
<%@ page import="Curriculum.MemberBean" %>
<%@ page import="Curriculum.GetMemberInformation" %>
<%@ page import="java.util.Objects" %><%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/21
  Time: 18:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/information.css">
    <script src="scripts/information.js"></script>
</head>
<body>
    <span id="contextPath" style="display:none;"></span>

    <div class="container">

        <div class="header1">
            <button onclick="location.href='my.jsp';" class="back-button">返回</button>
            <h1>个人信息</h1>
        </div>

        <%
            Object userId = session.getAttribute("userId");
            String avatarPath = (String) session.getAttribute("avatarPath");
            String nickname = (String) session.getAttribute("nickname");
            String account = (String) session.getAttribute("account");
            Boolean isMember = (Boolean) session.getAttribute("isMember");
            boolean success = session.getAttribute("success") != null ? (Boolean) session.getAttribute("success") : false;
            Date birthday = null;
            String gender = null;

            if(isMember){
                MemberBean member = GetMemberInformation.getMemberInformation((int) userId);
                if(member.getAvatar()!=null) {
                    avatarPath = member.getAvatar();
                }
                if(member.getNickname()!=null) {
                    nickname = member.getNickname();
                }
                birthday = member.getBirthday();
                gender = member.getGender();
            }

        %>
        <meta id="isMemberMeta" data-isMember="<%= isMember ? "true" : "false" %>" />
        <meta id="successMeta" data-success="<%= success ? "true" : "false" %>" />
        <meta id="userId" data-userId="<%= (int)userId %>" />

        <%
            if (success) {
                session.removeAttribute("success");
            }
        %>

        <div class="info-container">

            <%-- 第一栏：头像 --%>
            <div id="avatar-modification" class="special-info-row <%=!isMember ? "gray-text" : ""%>">
                <span class="label">头像：</span>
                <img src="<%=avatarPath%>" alt="头像" class="avatar">
                <input type="file" id="avatar-input" style="display:none;">
            </div>

            <div id="nickname-modification" class="info-row">
                <span class="label">昵称：</span>
                <span id="nickname-text" ><%= nickname %></span>
                <input type="text" id="nickname-input" class="nickname-input" value="<%= nickname %>" style="display:none;">
            </div>

            <div id="account-modification" class="info-row">
                <span class="label">账号：</span>
                <span><%=account%></span>
            </div>

            <div id="gender-modification" class="info-row <%=!isMember ? "gray-text" : ""%>">
                <span class="label">性别：</span>
                <span id="gender-text"><%=gender == null ? "无" : gender%></span>
                <select id="gender-select" class="gender-select" style="display:none;" >
                    <option value="无" <%= gender == null ? "selected" : "" %>>无 &nbsp</option>
                    <option value="女" <%=Objects.equals(gender, "女") ? "selected" : "" %>>女 &nbsp</option>
                    <option value="男" <%=Objects.equals(gender, "男") ? "selected" : "" %>>男 &nbsp</option>
                </select>
            </div>

            <div id="birthday-modification" class="info-row <%=!isMember ? "gray-text" : ""%>">
                <span class="label">生日：</span>
                <span id="birthday-text"><%=birthday == null ? "无" : birthday%></span>
                <input type="date" id="birthday-select" class="birthday-select" value="<%= birthday==null ? "无" : birthday%>" style="display:none;"/>
            </div>

            <div id="address" class="info-row <%=!isMember ? "gray-text" : ""%>" >
                <span class="label">收货地址</span>
            </div>

            <div id="member-application" class="info-row" >
                <span class="label">申请成为会员</span>
            </div>

            <div id="merchant-application" class="info-row">
                <span class="label">申请成为商家</span>
            </div>

            <div id="password-modification" class="info-row">
                <span class="label">修改密码</span>
            </div>

            <button class="logout-btn" >退出登录</button>

            <div id="message-container" class="message-container" style="display: none;">
                <p id="message-text"></p>
            </div>

        </div>
    </div>

    <%@ include file="member_application.jsp" %>
    <%@ include file="show_address.jsp" %>
    <%@ include file="operate_address.jsp" %>
    <%@ include file="add_address.jsp" %>
    <%@ include file="merchant_application.jsp" %>
</body>
</html>
