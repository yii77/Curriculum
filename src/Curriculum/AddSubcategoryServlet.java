package Curriculum;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/addSubcategory")
public class AddSubcategoryServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String categoryIdParam = request.getParameter("category_id");
        String name = request.getParameter("name");
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        response.setContentType("application/json;charset=UTF-8");

        if (categoryIdParam == null || categoryIdParam.isEmpty() || name == null || name.isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\": \"无效的请求参数\"}");
            return;
        }

        int categoryId = Integer.parseInt(categoryIdParam);
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = GetConnection.getConnection();
            String sql = "INSERT INTO subcategories (category_id, merchant_id, name) VALUES (?, ?, ?)";
            pstmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            pstmt.setInt(1, categoryId);
            pstmt.setInt(2, userId);
            pstmt.setString(3, name);

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                ResultSet generatedKeys = pstmt.getGeneratedKeys();
                if (generatedKeys.next()) {
                    int newId = generatedKeys.getInt(1);
                    response.getWriter().write("{\"id\": " + newId + ", \"name\": \"" + name + "\"}");
                }
            } else {
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"error\": \"新增失败\"}");
            }
        } catch (SQLException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ignored) {}
        }
    }
}
