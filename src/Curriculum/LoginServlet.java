package Curriculum;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

public class LoginServlet extends HttpServlet {

    // 处理 POST 请求（登录提交）
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String account = request.getParameter("login_account");
        String password = request.getParameter("login_password");
        String savePassword = request.getParameter("savePassword");  // 获取“记住密码”复选框的值
        String redirectTo = request.getParameter("redirectTo");
        String nickname = "momo";
        String avatarPath = "styles/avatars/default-avatar.jpg";

        try {
            Connection conn = GetConnection.getConnection();
            PreparedStatement stmt = conn.prepareStatement("SELECT id, account FROM users WHERE account = ? AND password = ?");
            stmt.setString(1, account);
            stmt.setString(2, password);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                //如果账号存在，保存id至session
                int userId = rs.getInt("id");
                HttpSession session = request.getSession();
                System.out.println("Login Session ID: " + (session != null ? session.getId() : "No session"));
                session.setAttribute("userId", userId);
                session.setAttribute("account",account);


                Cookie accountCookie = new Cookie("accountCookie", account);
                Cookie passwordCookie = new Cookie("passwordCookie", password);

// 设置 Cookie 有效期为 30 天
                accountCookie.setMaxAge(60 * 60 * 24 * 30);  // 30 天
                passwordCookie.setMaxAge(60 * 60 * 24 * 30);  // 30 天
                accountCookie.setPath("/");
                passwordCookie.setPath("/");

                response.addCookie(accountCookie);
                response.addCookie(passwordCookie);

// 如果未勾选“记住密码”，则删除之前保存的 Cookie
                if (!"on".equals(savePassword)) {
                    accountCookie = new Cookie("accountCookie", "");
                    passwordCookie = new Cookie("passwordCookie", "");

                    accountCookie.setMaxAge(0);  // 删除 Cookie
                    passwordCookie.setMaxAge(0);  // 删除 Cookie
                    accountCookie.setPath("/");
                    passwordCookie.setPath("/");

                    response.addCookie(accountCookie);
                    response.addCookie(passwordCookie);
                }


                // 判断是否是商家
                boolean isMerchant = checkMerchant(conn, userId,session);
                if(isMerchant){
                    response.sendRedirect("merchant_order.jsp");
                    return;
                }

                // 判断是否是会员
                boolean isMember = checkMember(conn, userId);


                if(isMember){
                    String sql = "SELECT nickname, avatar FROM members WHERE user_id = ?";
                    PreparedStatement stmtForInformation = conn.prepareStatement(sql);
                    stmtForInformation.setInt(1, userId);
                    ResultSet rsForInformation=stmtForInformation.executeQuery();
                    if(rsForInformation.next()){
                        if(rsForInformation.getString("nickname")!=null) {
                            nickname = rsForInformation.getString("nickname");
                        }
                        if(rsForInformation.getString("avatar")!=null){
                            avatarPath = rsForInformation.getString("avatar");
                        }
                    }
                }
                session.setAttribute("isMember",isMember);
                session.setAttribute("nickname",nickname);
                session.setAttribute("avatarPath",avatarPath);
                request.getRequestDispatcher(redirectTo).forward(request, response);

            }else {
                //如果错误
                request.setAttribute("errorLoginPrompt", "用户名或密码错误，请重试！");
                request.getRequestDispatcher(redirectTo).forward(request, response);
            }
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    private boolean checkMerchant(Connection conn, int userId, HttpSession session) throws SQLException {
        String sql = "SELECT user_id, shop_name, shop_logo FROM merchants WHERE user_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    // 如果商家存在，将商家信息保存到 session
                    String shopName = rs.getString("shop_name");
                    String shopLogo = rs.getString("shop_logo");

                    session.setAttribute("shopName", shopName != null ? shopName : "默认店铺名称");
                    session.setAttribute("shopLogo", shopLogo != null ? shopLogo : "styles/logos/default-logo.jpg");

                    return true; // 表示是商家
                }
            }
        }
        return false; // 不是商家
    }


    private boolean checkMember(Connection conn, int userId) throws SQLException {
        String sql = "SELECT user_id FROM members WHERE user_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            ResultSet rs = stmt.executeQuery();

            // 缓存 rs.next() 的结果
            boolean hasMember = rs.next();
            return hasMember;
        }
    }


}
