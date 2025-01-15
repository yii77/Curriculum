<%--
  Created by IntelliJ IDEA.
  User: 洁洁
  Date: 2024/12/30
  Time: 13:49
  To change this template use File | Settings | File Templates.
--%>
<%@ page import="Curriculum.GetConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Title</title>
    <link rel="stylesheet" href="styles/merchant_my-modal.css">
</head>
<body>

<%
    Integer currentUseId = (Integer) session.getAttribute("userId");
    String categoryIdParam = request.getParameter("categoryId");
    int categoryId = (categoryIdParam != null && !categoryIdParam.isEmpty()) ? Integer.parseInt(categoryIdParam) : 0;;
    String categoryName = request.getParameter("categoryName");
    List<Map<String, Object>> subcategories = new ArrayList<>();
    ResultSet sub_rs = null;
    PreparedStatement sub_pstmt = null;
    Connection sub_conn = null;

    System.out.println("Received categoryId: " + categoryId);
    System.out.println("Received categoryName: " + categoryName);


    try {
        // 获取数据库连接
        sub_conn = GetConnection.getConnection();

        // 查询符合 user_id 和 category_id 条件的子分类数据
        sub_pstmt = sub_conn.prepareStatement(
                "SELECT id, name FROM subcategories WHERE merchant_id = ? AND category_id = ?"
        );

        sub_pstmt.setInt(1, currentUseId);
        sub_pstmt.setInt(2, categoryId);
        sub_rs = sub_pstmt.executeQuery();

        // 处理结果集
        while (sub_rs.next()) {
            Map<String, Object> subcategory = new HashMap<>();
            subcategory.put("id", sub_rs.getInt("id"));
            subcategory.put("name", sub_rs.getString("name"));
            subcategories.add(subcategory);
        }

    } catch (SQLException e) {
        throw new RuntimeException(e); // 抛出运行时异常
    } finally {
        // 关闭资源
        if (sub_rs != null) try { sub_rs.close(); } catch (SQLException ignored) {}
        if (sub_pstmt != null) try { sub_pstmt.close(); } catch (SQLException ignored) {}
        if (sub_conn != null) try { sub_conn.close(); } catch (SQLException ignored) {}
    }

%>

<div id="subcategoryModal" class="modal">

    <div class="modal-content">
        <div class="header">
            <h2 id="categoryName" class="categoryName"><%= categoryName %></h2>
            <span class="subcategory-close" >&times;</span>
        </div>

        <div class="subcategories-container" id="subcategoriesContainer"></div>

        <%
            for (Map<String, Object> subcategory : subcategories) {
        %>
            <div class="subcategory-card" data-id="<%= subcategory.get("id") %>"  >
                <input type="text" id="subcategoryname-input" class="subcategory-name" value="<%= (String) subcategory.get("name") %>" style="display:none;">
                <p><%= (String) subcategory.get("name") %></p>
                <div class="button-container">
                    <button class="delete-button">一</button>
                    <button class="edit-button">🖊</button>
                </div>
            </div>
        <% } %>

        <button id="addSubcategoryButton" class="add-subcategory-button" >+</button>
    </div>
</div>
</body>
</html>
