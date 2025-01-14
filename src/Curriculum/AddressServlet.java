package Curriculum;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

public class AddressServlet extends HttpServlet {


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


        // 获取session中的userId
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        // 获取表单数据
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String deleteBtn = request.getParameter("delete");
        String modifyBtn = request.getParameter("modify");
        String index = request.getParameter("addressIndex");


        // 创建数据库连接
        Connection conn = null;
        try {
            conn = GetConnection.getConnection();
            if (deleteBtn != null) {
                int addressIndex = Integer.parseInt(index);
                System.out.println("33333333333333333333333333");
                String deleteAddressSql = """
                    DELETE FROM addresses
                    WHERE user_id = ?
                      AND id = (
                          SELECT id
                          FROM (
                              SELECT id, ROW_NUMBER() OVER (ORDER BY id) AS row_num
                              FROM addresses
                              WHERE user_id = ?
                          ) temp
                          WHERE row_num = ?
                      )
                """;
                PreparedStatement stmt = conn.prepareStatement(deleteAddressSql);
                stmt.setInt(1, userId);
                stmt.setInt(2, userId);  // 子查询的 user_id 参数
                stmt.setInt(3, addressIndex + 1); // 行号是 index + 1
                stmt.executeUpdate();
                session.setAttribute("success", true);
                request.getRequestDispatcher("information.jsp").forward(request, response);
            } else if (modifyBtn != null) {
                int addressIndex = Integer.parseInt(index);
                String updateAddressSql = """
                    UPDATE addresses
                    SET name = ?, phone_number = ?, address = ?
                    WHERE user_id = ?
                      AND id = (
                          SELECT id
                          FROM (
                              SELECT id, ROW_NUMBER() OVER (ORDER BY id) AS row_num
                              FROM addresses
                              WHERE user_id = ?
                          ) temp
                          WHERE row_num = ?
                      )
                """;
                PreparedStatement stmt = conn.prepareStatement(updateAddressSql);
                stmt.setString(1, name);
                stmt.setString(2, phone);
                stmt.setString(3, address);
                stmt.setInt(4, userId);
                stmt.setInt(5, userId);  // 子查询的 user_id 参数
                stmt.setInt(6, addressIndex + 1); // 行号是 index + 1
                stmt.executeUpdate();
                session.setAttribute("success", true);
                request.getRequestDispatcher("information.jsp").forward(request, response);
            } else {
                Boolean isMember = (Boolean) session.getAttribute("isMember");

                if (isMember == null) {
                    String checkMemberSql = "SELECT COUNT(*) FROM members WHERE user_id = ?";
                    PreparedStatement checkStmt = conn.prepareStatement(checkMemberSql);
                    checkStmt.setInt(1, userId);
                    ResultSet rs = checkStmt.executeQuery();
                    isMember = rs.next() && rs.getInt(1) > 0; // 如果存在记录
                    session.setAttribute("isMember", isMember); // 更新 session
                }

                if (!isMember) {
                    String insertMemberSql = "INSERT INTO members (user_id) VALUES (?)";
                    PreparedStatement stmt = conn.prepareStatement(insertMemberSql);
                    stmt.setInt(1, userId);
                    stmt.executeUpdate();
                    isMember = true;
                }

                // 2. 在addresses表中插入新地址数据
                String insertAddressSql = "INSERT INTO addresses (user_id, address_type, name, phone_number, address) VALUES (?, 'member', ?, ?, ?)";
                PreparedStatement stmt1 = conn.prepareStatement(insertAddressSql);
                stmt1.setInt(1, userId);
                stmt1.setString(2, name);
                stmt1.setString(3, phone);
                stmt1.setString(4, address);
                stmt1.executeUpdate();


                if(isMember == null || !isMember){
                    session.setAttribute("isMember", false);
                }else {
                    session.setAttribute("isMember", true);
                }
                request.getRequestDispatcher("information.jsp").forward(request, response);

            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println("SQL Error: " + e.getMessage());
        } finally {

            try {
                conn.close();
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
        }
    }
}