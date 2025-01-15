package Curriculum;
import com.google.gson.Gson;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;
import java.util.*;

@WebServlet("/getProducts")
public class GetProductsServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int subcategoryId = Integer.parseInt(request.getParameter("subcategoryId"));
        int merchantId = (int) request.getSession().getAttribute("userId");

        List<Map<String, Object>> products = new ArrayList<>();
        String query = "SELECT id, name, price, description, images FROM products WHERE merchant_id = ? AND subcategory_id = ?";

        try (Connection conn = GetConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(query)) {
            pstmt.setInt(1, merchantId);
            pstmt.setInt(2, subcategoryId);

            try (ResultSet rs = pstmt.executeQuery()) {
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
            e.printStackTrace();
        }

        response.setContentType("application/json");
        response.getWriter().write(new Gson().toJson(products));
    }
}

