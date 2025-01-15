<%-- merchant_management.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Curriculum.GetConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.Map" %>
<%@ page import="java.util.HashMap" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.List" %>
<html>
<head>
    <title>商品管理</title>
    <link rel="stylesheet" href="styles/merchant_management.css">
    <script src="scripts/merchant_management.js"></script>
    <style>
        /* 侧边栏样式 */
        .sidebar {
            height: 100%;
            width: 250px;
            position: fixed;
            z-index: 1;
            top: 0;
            left: 0;
            background-color: #f1f1f1;
            overflow-x: hidden;
            padding-top: 16px;
        }

        .sidebar a {
            padding: 6px 8px 6px 16px;
            text-decoration: none;
            font-size: 20px;
            color: #818181;
            display: block;
        }

        .sidebar a:hover {
            color: black;
        }

        .main-content {
            margin-left: 250px; /* 侧边栏的宽度 */
            padding: 20px;
        }

        /* 横向导航栏样式 */
        .horizontal-nav {
            background-color: #fccf58;
            overflow: hidden;
            margin-bottom: 20px;
        }

        .horizontal-nav a {
            float: left;
            display: block;
            color: #818181;
            text-align: center;
            padding: 14px 16px;
            text-decoration: none;
        }

        .horizontal-nav a:hover {
            background-color: #fccf58;
            color: black;
        }
    </style>
</head>
<body>
<h1>商品管理</h1>
<p>这是商品管理页面。</p>

<%
    List<Map<String, Object>> categories = new ArrayList<>();
    List<Map<String, Object>> subcategories = new ArrayList<>();
    ResultSet rs = null;
    PreparedStatement pstmt = null;
    Connection conn = null;
    try {
        conn = GetConnection.getConnection();

        // 获取所有分类
        pstmt = conn.prepareStatement("SELECT id, name FROM categories");
        rs = pstmt.executeQuery();
        while (rs.next()) {
            Map<String, Object> category = new HashMap<>();
            category.put("id", rs.getInt("id"));
            category.put("name", rs.getString("name"));
            categories.add(category);
        }

        // 获取所有子分类
        pstmt = conn.prepareStatement("SELECT id, name, category_id FROM subcategories");
        rs = pstmt.executeQuery();
        while (rs.next()) {
            Map<String, Object> subcategory = new HashMap<>();
            subcategory.put("id", rs.getInt("id"));
            subcategory.put("name", rs.getString("name"));
            subcategory.put("category_id", rs.getInt("category_id"));
            subcategories.add(subcategory);
        }
    } catch (SQLException e) {
        throw new RuntimeException(e);
    } finally {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (conn != null) conn.close();
    }
%>

<div class="sidebar">
    <div class="categories-container">
        <% for (Map<String, Object> category : categories) { %>
        <a href="javascript:void(0);" data-id="<%= category.get("id") %>" onclick="loadSubcategories(this)">
            <%= category.get("name") %>
        </a>
        <% } %>
    </div>
</div>

<div class="main-content">
    <div class="horizontal-nav" id="horizontal-nav">
        <!-- 子分类横向导航栏将在这里显示 -->
    </div>
    <!-- 在这里添加商品管理相关功能，例如商品列表、添加商品、删除商品等 -->
</div>

<script>
    // 预加载所有子分类信息
    const allSubcategories = <%
        out.print("[");
        for (int i = 0; i < subcategories.size(); i++) {
            Map<String, Object> subcategory = subcategories.get(i);
            out.print("{id: " + subcategory.get("id") + ", name: '" + subcategory.get("name") + "', category_id: " + subcategory.get("category_id") + "}");
            if (i < subcategories.size() - 1) {
                out.print(", ");
            }
        }
        out.print("]");
    %>;

    function loadSubcategories(element) {
        const categoryId = element.getAttribute('data-id');
        const horizontalNav = document.getElementById('horizontal-nav');
        horizontalNav.innerHTML = ''; // 清空当前显示的横向导航栏

        // 过滤出当前分类的子分类
        const currentSubcategories = allSubcategories.filter(subcategory => subcategory.category_id === parseInt(categoryId));

        // 显示横向导航栏
        currentSubcategories.forEach(subcategory => {
            const subcategoryElement = document.createElement('a');
            subcategoryElement.href = "javascript:void(0);";
            subcategoryElement.textContent = subcategory.name;
            subcategoryElement.setAttribute('data-id', subcategory.id);
            subcategoryElement.onclick = function() {
                loadSubcategoryDetails(this);
            };
            horizontalNav.appendChild(subcategoryElement);
        });
    }

    function loadSubcategoryDetails(element) {
        const subcategoryId = element.getAttribute('data-id');
        // 这里可以添加逻辑来处理子分类的详细信息
        alert('子分类ID: ' + subcategoryId);
    }
</script>

</body>
</html>