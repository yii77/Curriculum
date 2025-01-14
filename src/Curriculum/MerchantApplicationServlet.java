package Curriculum;

import jakarta.servlet.ServletException;

import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class MerchantApplicationServlet extends HttpServlet{

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        String shopLogo = request.getParameter("logoSrc");
        String shopName = request.getParameter("shopName");
        String contactName = request.getParameter("contactName");
        String contactPhone = request.getParameter("contactPhone");
        String shopDescription = request.getParameter("description");

        String shippingName = request.getParameter("shippingName");
        String shippingPhone = request.getParameter("shippingPhone");
        String shippingAddress = request.getParameter("shippingAddress");


        try {
            Connection connection = GetConnection.getConnection();

            // 删除 addresses 表中 address_type 为 'member' 且 user_id 一致的记录
            String deleteAddressQuery = "DELETE FROM addresses WHERE user_id = ? AND address_type = 'member'";
            try (PreparedStatement deleteAddressStmt = connection.prepareStatement(deleteAddressQuery)) {
                deleteAddressStmt.setInt(1, userId);
                deleteAddressStmt.executeUpdate();
            }

            // 删除 members 表中 user_id 一致的记录
            String deleteMemberQuery = "DELETE FROM members WHERE user_id = ?";
            try (PreparedStatement deleteMemberStmt = connection.prepareStatement(deleteMemberQuery)) {
                deleteMemberStmt.setInt(1, userId);
                deleteMemberStmt.executeUpdate();
            }

            // 插入 merchants 表
            String merchantInsertQuery = "INSERT INTO merchants (user_id, shop_logo, shop_name, contact_name, contact_number, shop_description) VALUES (?, ?, ?, ?, ?, ?)";
            try (PreparedStatement merchantStmt = connection.prepareStatement(merchantInsertQuery)) {
                merchantStmt.setInt(1, userId);
                merchantStmt.setString(2, shopLogo);
                merchantStmt.setString(3, shopName);
                merchantStmt.setString(4, contactName);
                merchantStmt.setString(5, contactPhone);
                merchantStmt.setString(6, shopDescription);
                merchantStmt.executeUpdate();
            }

            // 插入 addresses 表
            String addressInsertQuery = "INSERT INTO addresses (user_id, address_type, name, phone_number, address) VALUES (?, 'merchant', ?, ?, ?)";
            try (PreparedStatement addressStmt = connection.prepareStatement(addressInsertQuery)) {
                addressStmt.setInt(1, userId);
                addressStmt.setString(2, shippingName);
                addressStmt.setString(3, shippingPhone);
                addressStmt.setString(4, shippingAddress);
                addressStmt.executeUpdate();
            }
            session.setAttribute("shopLogo",shopLogo);
            session.setAttribute("shopName",shopName);
            session.removeAttribute("isMember");
            response.sendRedirect("merchant_order.jsp");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Error processing merchant application.");
        }
    }
}
