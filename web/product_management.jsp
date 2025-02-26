<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="Curriculum.GetConnection" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<html>
<head>
    <title>商品管理</title>
    <link rel="stylesheet" href="styles/product_management.css">
    <script src="scripts/product_management.js" defer></script>
</head>
<body>

<%
    int userId = (int) session.getAttribute("userId");

    List<Map<String, Object>> categories = new ArrayList<>();
    List<Map<String, Object>> subcategories = new ArrayList<>();
    List<Map<String, Object>> products = new ArrayList<>();
    Connection conn = null;

    String subcategoriesQuery = "SELECT DISTINCT category_id FROM subcategories WHERE merchant_id = ?";
    String categoriesQuery = "SELECT id, name FROM categories WHERE id = ?";
    String productsQuery = "SELECT id, name, price, description, images FROM products WHERE merchant_id = ? AND subcategory_id = ?";
    try {
        conn = GetConnection.getConnection();
        // 获取所有分类
        PreparedStatement pstmt1 = conn.prepareStatement(subcategoriesQuery);
        pstmt1.setInt(1, userId);
        ResultSet rs1 = pstmt1.executeQuery();
        Set<Integer> categoryIds = new HashSet<>();
        while (rs1.next()) {
            categoryIds.add(rs1.getInt("category_id"));
        }
        rs1.close();
        pstmt1.close();

        PreparedStatement pstmt2 = conn.prepareStatement(categoriesQuery);
        for (Integer categoryId : categoryIds) {
            pstmt2.setInt(1, categoryId);
            ResultSet rs2 = pstmt2.executeQuery();

            while (rs2.next()) {
                Map<String, Object> category = new HashMap<>();
                category.put("id", rs2.getInt("id"));
                category.put("name", rs2.getString("name"));
                categories.add(category);
            }
            rs2.close();
        }
        pstmt2.close();

        PreparedStatement pstmt3 = conn.prepareStatement("SELECT id, name, category_id FROM subcategories WHERE merchant_id = ?");
        pstmt3.setInt(1, userId);
        try (ResultSet rs3 = pstmt3.executeQuery()) {
            while (rs3.next()) {
                Map<String, Object> subcategory = new HashMap<>();
                subcategory.put("id", rs3.getInt("id"));
                subcategory.put("name", rs3.getString("name"));
                subcategory.put("category_id", rs3.getInt("category_id"));
                subcategories.add(subcategory);
            }
        }

        PreparedStatement pstmt4 = conn.prepareStatement(productsQuery);
        pstmt4.setInt(1, userId);
        pstmt4.setInt(2, -1); // 默认查询一个不可能的 subcategory_id，避免初次加载时获取数据
        try (ResultSet rs = pstmt4.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> product = new HashMap<>();
                product.put("id", rs.getInt("id"));
                product.put("name", rs.getString("name"));
                product.put("price", rs.getBigDecimal("price"));
                product.put("description", rs.getString("description"));
                product.put("images", rs.getString("images"));
                products.add(product);
            }
        }
    } catch (SQLException e) {
        throw new RuntimeException(e);
    }
%>

<div class="sidebar">
    <button onclick="location.href='merchant_my.jsp';" class="back-button">返回</button>
    <div class="categories-container">
        <% for (Map<String, Object> category : categories) { %>
        <a href="javascript:void(0);" data-id="<%= category.get("id") %>">
            <%= category.get("name") %>
        </a>
        <% } %>
    </div>
</div>

<div class="main-content">
    <div class="horizontal-nav" id="horizontal-nav">
        <!-- 子分类横向导航栏将在这里显示 -->
    </div>
    <div class="products-container" id="products-container">
        <!-- 商品卡片将在这里显示 -->
    </div>

    <div class="button-container">
        <button class="add-button" id="add-button">+</button>
    </div>

</div>

<script id="all-subcategories" type="application/json">
<%
    out.print("[");
    for (int i = 0; i < subcategories.size(); i++) {
        Map<String, Object> subcategory = subcategories.get(i);
        out.print("{\"id\": " + subcategory.get("id") + ", \"name\": \"" + subcategory.get("name") + "\", \"category_id\": " + subcategory.get("category_id") + "}");
        if (i < subcategories.size() - 1) {
            out.print(", ");
        }
    }
    out.print("]");
%>
</script>

<script id="initial-products" type="application/json">
<%
    out.print("[");
    for (int i = 0; i < products.size(); i++) {
        Map<String, Object> product = products.get(i);
        out.print("{\"id\": " + product.get("id") +
                ", \"name\": \"" + product.get("name") + "\"" +
                ", \"price\": " + product.get("price") +
                ", \"description\": \"" + product.get("description") + "\"" +
                ", \"images\": " + product.get("images") + "}");
        if (i < products.size() - 1) {
            out.print(", ");
        }
    }
    out.print("]");
%>
</script>

<%@ include file="add_project.jsp" %>
</body>
</html>
