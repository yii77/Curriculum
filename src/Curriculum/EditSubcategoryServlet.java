package Curriculum;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

@WebServlet("/editSubcategory")
public class EditSubcategoryServlet extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idParam = request.getParameter("id");
        String newName = request.getParameter("name");
        response.setContentType("text/plain;charset=UTF-8");
        System.out.println("id:"+idParam+"名字："+newName);

        if (idParam == null || idParam.isEmpty() || newName == null || newName.isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("无效的请求参数");
            return;
        }

        int id = Integer.parseInt(idParam);
        Connection conn = null;
        PreparedStatement pstmt = null;

        try {
            conn = GetConnection.getConnection();
            String sql = "UPDATE subcategories SET name = ? WHERE id = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, newName);
            pstmt.setInt(2, id);

            int rows = pstmt.executeUpdate();
            if (rows > 0) {
                response.getWriter().write("更新成功");
            } else {
                response.getWriter().write("更新失败，子分类不存在");
            }
        } catch (SQLException e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("更新失败：" + e.getMessage());
        } finally {
            try {
                if (pstmt != null) pstmt.close();
                if (conn != null) conn.close();
            } catch (SQLException ignored) {}
        }
    }
}

