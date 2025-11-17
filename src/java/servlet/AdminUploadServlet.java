package servlet;

import db.DBConn;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.util.Base64;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

@WebServlet("/AdminUploadServlet")
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, // 2MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 50)

public class AdminUploadServlet extends HttpServlet {
    /*
     create images folder at, C:\Users\PC Name\Documents\NetBeansProjects\ImageProject\build\web\images
     */

    public static final String UPLOAD_DIR = "images";
    public String dbFileName = "";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        String productName = request.getParameter("productName");
        String productCategory = request.getParameter("productCategory");
        String productPrice = request.getParameter("productPrice");
        String productCondition = request.getParameter("productCondition");
        String totalStock = request.getParameter("totalStock");
        String productDesc = request.getParameter("productDesc");
        Part filePart = request.getPart("productImage"); // Retrieve the file part
        InputStream fileInputStream = filePart.getInputStream(); 
        try {

            Connection con = DBConn.getConnection();
            PreparedStatement pst = con.prepareStatement("insert into product values(?,?,?,?,?,?,?,?)");
            pst.setInt(1, 0);
            pst.setString(2, productName);
            pst.setString(3, productCategory);
            pst.setString(4, productPrice);
            pst.setString(5, productCondition);
            pst.setString(6, totalStock);
            pst.setString(7, productDesc);
            pst.setBlob(8, fileInputStream);
          //  pst.setString(7, savePath);
            pst.executeUpdate();
            out.println("<center><h1>Image inserted Succesfully......</h1></center>");
            response.sendRedirect("viewProduct.jsp");
            
          //  out.println("<center><a href='display.jsp?id=" + id + "'>Display</a></center>");
        } catch (Exception e) {
            out.println(e);
        }

    }
    // file name of the upload file is included in content-disposition header like this:
    //form-data; name="dataFile"; filename="PHOTO.JPG"

    private String extractFileName(Part part) {//This method will print the file name.
        String contentDisp = part.getHeader("content-disposition");
        String[] items = contentDisp.split(";");
        for (String s : items) {
            if (s.trim().startsWith("filename")) {
                return s.substring(s.indexOf("=") + 2, s.length() - 1);
            }
        }
        return "";
    }
}
