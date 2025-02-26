package Curriculum;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.*;
import java.sql.*;

public class RegisterServlet extends HttpServlet{
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String account = request.getParameter("register_account");
        String password = request.getParameter("register_password");
        String backTo = request.getParameter("backTo");
        if (!isValidAccount(account)) {
            request.setAttribute("errorRegisterPrompt", "账号格式输入错误，请重新输入！");
            request.getRequestDispatcher(backTo).forward(request, response);
            return;
        }

        try {
            Connection conn = GetConnection.getConnection();
            String sqlExist = "SELECT * FROM users WHERE account = ?";
            PreparedStatement pstmt = conn.prepareStatement(sqlExist);
            pstmt.setString(1, account);
            ResultSet rs = pstmt.executeQuery();
            if(rs.next()){//如果存在
                request.setAttribute("errorRegisterPrompt", "该账户已被注册，换一个吧~");
                request.getRequestDispatcher(backTo).forward(request, response);
            }else {//如果不存在，插入

                String sqlInsert = "INSERT INTO users (account, password) VALUES (?, ?)";
                PreparedStatement pstmtInsert = conn.prepareStatement(sqlInsert);
                pstmtInsert.setString(1, account);
                pstmtInsert.setString(2, password);
                pstmtInsert.executeUpdate();
                request.setAttribute("registerPrompt", "注册成功，去登录吧~");
                request.getRequestDispatcher(backTo).forward(request, response);
            }
        } catch (SQLException e) {
            throw new RuntimeException(e);
        }


    }

    //不合法返回false
    private boolean isValidAccount(String account) {
        return account != null && !account.isEmpty() && account.length() <= 12 && !account.contains(" ") && account.matches("^[A-Za-z][A-Za-z0-9_]*$");
    }


}
