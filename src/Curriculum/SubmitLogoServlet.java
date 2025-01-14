package Curriculum;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.Paths;
import java.sql.Connection;

@WebServlet("/submitLogo")
@MultipartConfig
public class SubmitLogoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();

        try {
            Part valuePart = request.getPart("value");
            String fileName = Paths.get(valuePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("/") + "styles/logos/";

            // Debug log for paths
            System.out.println("上传路径: " + uploadPath);
            String realPath = uploadPath + fileName;
            System.out.println("文件实际保存路径: " + realPath);

            // Ensure directory exists
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists() && !uploadDir.mkdirs()) {
                throw new IOException("Failed to create upload directory: " + uploadPath);
            }

            // Save file
            try (InputStream fileContent = valuePart.getInputStream();
                 OutputStream outStream = new FileOutputStream(realPath)) {
                byte[] buffer = new byte[1024];
                int bytesRead;
                while ((bytesRead = fileContent.read(buffer)) != -1) {
                    outStream.write(buffer, 0, bytesRead);
                }
            }

            // Save the logo path in the session
            String value = "styles/logos/" + fileName;
            session.setAttribute("logoPath", value);

        } catch (Exception e) {
            e.printStackTrace();
            throw new ServletException("File upload failed: " + e.getMessage(), e);
        }
    }
}
