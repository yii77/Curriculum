package Curriculum;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import jakarta.servlet.http.Part;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Paths;
import java.sql.*;

@WebServlet("/updateMemberInfo")
@MultipartConfig
public class UpdateMemberInfoServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        try {
            Part fieldPart = request.getPart("field");
            Part valuePart = request.getPart("value");
            Part userIdPart = request.getPart("userId");

            String field = new String(fieldPart.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            String value = new String(valuePart.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            String userId = new String(userIdPart.getInputStream().readAllBytes(), StandardCharsets.UTF_8);


            Connection conn = GetConnection.getConnection();

            String updateQuery = "";
            if (field.equals("avatar")) {

                String fileName = Paths.get(valuePart.getSubmittedFileName()).getFileName().toString();
                String uploadPath = "styles/avatars/";
                value = uploadPath + fileName;

                String realPath=getServletContext().getRealPath("/") + value;
                System.out.println(realPath);
                File uploadDir = new File(uploadPath);
                if (!uploadDir.exists()) {
                    uploadDir.mkdir();
                }

                // 将文件保存到服务器
                InputStream fileContent = valuePart.getInputStream();
                try (OutputStream outStream = new FileOutputStream(realPath)) {
                    int read;
                    byte[] bytes = new byte[1024];
                    while ((read = fileContent.read(bytes)) != -1) {
                        outStream.write(bytes, 0, read);
                    }
                }
                updateQuery = "UPDATE members SET avatar = ? WHERE user_id = ?";
            }
            else if (field.equals("nickname")) {
                updateQuery = "UPDATE members SET nickname = ? WHERE user_id = ?";
            } else if (field.equals("gender")) {
                updateQuery = "UPDATE members SET gender = ? WHERE user_id = ?";
            } else if (field.equals("birthday")) {
                updateQuery = "UPDATE members SET birthday = ? WHERE user_id = ?";
            } else {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            PreparedStatement pstmt = conn.prepareStatement(updateQuery);
            pstmt.setString(1, value);
            pstmt.setInt(2, Integer.parseInt(userId));

            int rowsUpdated = pstmt.executeUpdate();
            if (rowsUpdated <= 0) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            }

            pstmt.close();
            conn.close();
        } catch (NumberFormatException e) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
        } catch (SQLException e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            return;}
    }

}
