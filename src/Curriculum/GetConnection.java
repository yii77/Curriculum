package Curriculum;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class GetConnection {
    public static Connection getConnection() throws SQLException {
        // 这里应该使用你的数据库连接参数
        return DriverManager.getConnection("jdbc:mysql://localhost:3306/curriculum?serverTimezone=UTC", "root", "howtoflee1123");
    }
}
