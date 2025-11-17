<%-- 
    Document   : admin-product-delete
    Author     : azira
--%>

<%@page import="product.ProductDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Nozhaar Empire Curtain - Home</title>
    </head>
    <body>
        
        <%
            String productID = request.getParameter("id");
            ProductDAO productdao = new ProductDAO();
            int result = productdao.deleteProduct(productID);

            String id = request.getParameter("id");
            productdao.deleteProduct(productID);
            out.println("<script type=\"text/javascript\">");
            out.println("alert(\"Success update the Record\")");
            out.print("<p>Delete successfully!</p>");
            request.getRequestDispatcher("viewProduct.jsp").include(request, response);
        %>
        
    </body>
</html>