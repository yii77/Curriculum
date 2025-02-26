<%@ page import="Curriculum.GetConnection" %>
<%@ page import="java.sql.Connection" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.SQLException" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>首页</title>
  <link rel="stylesheet" href="styles/index.css">
  <script src="scripts/index.js" defer></script> <!-- 引入单独的 JS 文件 -->
</head>
<body>

<div class="bar">
  <div class="search-bar">
    <input type="text" class="searchInput" id="searchInput" placeholder="搜索商品...">
    <button class="searchButton" id="searchButton">搜索</button>
  </div>

  <div class="category-bar" id="categoryBar">
    <button class="category-button all" data-id="all">全部</button>
    <%
      Connection conn = null;
      PreparedStatement stmt = null;
      ResultSet rs = null;
      try {
        // 使用 GetConnection 类获取数据库连接
        conn = GetConnection.getConnection();
        String sql = "SELECT id, name FROM categories";
        stmt = conn.prepareStatement(sql);
        rs = stmt.executeQuery();

        // 动态生成分类按钮
        while (rs.next()) {
          int categoryId = rs.getInt("id");
          String categoryName = rs.getString("name");
    %>
    <button class="category-button" data-id="<%= categoryId %>"><%= categoryName %></button>
    <%
        }
      } catch (Exception e) {
        e.printStackTrace();
      } finally {
        try {
          if (rs != null) rs.close();
          if (stmt != null) stmt.close();
          if (conn != null) conn.close();
        } catch (SQLException e) {
          e.printStackTrace();
        }
      }
    %>

  </div>
</div>


<div class="container">
  <div class="product-list" id="productList">
    <!-- 产品列表将在这里动态显示 -->
  </div>
  <div class="help">

  </div>
</div>

<div id="message-container" class="message-container" style="display: none;">
  <p id="message-text"></p>
</div>


<%@ include file="product.jsp" %>

<%@ include file="login.jsp" %>

<%@ include file="register.jsp" %>

<%
  request.setAttribute("currentPage", "index");
  RequestDispatcher dispatcher = request.getRequestDispatcher("footer.jsp");
  dispatcher.include(request, response);
%>
</body>
</html>