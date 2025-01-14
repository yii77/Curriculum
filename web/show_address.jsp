<%@ page import="java.sql.Connection" %>
<%@ page import="Curriculum.GetConnection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %><%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/27
  Time: 00:32
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/information-modal.css">
</head>
<body>
<div id="showAddressModal" class="modal">
    <div class="modal-content">
        <div class="header">
            <h2>收货地址</h2>
            <span class="show-address-close">&times;</span>
        </div>

        <%
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                Connection conn = null;
                int i;
            try {
                    conn = GetConnection.getConnection();
                    String sql = "SELECT * FROM addresses WHERE user_id = ?";
                    pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, (int) userId);
                    rs = pstmt.executeQuery();
                    i = 1;
                while (rs.next()) {
                        String name = rs.getString("name");
                        String phoneNumber = rs.getString("phone_number");
                        String address = rs.getString("address");

                        out.println("<div id='address\" + i + \"' class='address-row'>");
                        out.println("<div class='info-item'> <strong>姓名：</strong>" + name + "</div>");
                        out.println("<div class='info-item'> <strong>电话：</strong>" + phoneNumber + "</div>");
                        out.println("<div class='info-item'> <strong>地址：</strong>" + address + "</div>");
                        out.println("</div>");
                        i++;

                    }

                } catch (SQLException e) {
                    throw new RuntimeException(e);
                } finally {
                    if (conn != null) {
                        conn.close();
                    }
                }


        %>

        <button id="add-address" class="add-address" >新增地址</button>
    </div>
</div>
</body>
</html>