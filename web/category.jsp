        <%@ page import="Curriculum.GetConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/30
  Time: 13:48
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/merchant_my-modal.css">
    <script src="scripts/merchant_my.js"></script>
</head>
<body>
<%
    List<Map<String, Object>> categories = new ArrayList<>();
    ResultSet rs = null;
    PreparedStatement pstmt = null;
    Connection conn = null;
    try {
        conn = GetConnection.getConnection();
        pstmt = conn.prepareStatement("SELECT id, name FROM categories");
        rs = pstmt.executeQuery();

        while (rs.next()) {
            Map<String, Object> category = new HashMap<>();
            category.put("id", rs.getInt("id"));
            category.put("name", rs.getString("name"));
            categories.add(category);
        }
    } catch (SQLException e) {
        throw new RuntimeException(e);
    } finally {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }


%>

<div id="categoryModal" class="modal">
    <div class="modal-content">
    <div class="header">
        <h2>选择分类</h2>
        <span class="category-close" >&times;</span>
    </div>
        <div class="categories-container">
            <% for (Map<String, Object> category : categories) { %>
            <div class="category-card"  data-id="<%= category.get("id") %>">
                <p class="category"><%= category.get("name") %></p>
            </div>
            <% } %>
        </div>
    </div>
</div>

</body>
</html>
