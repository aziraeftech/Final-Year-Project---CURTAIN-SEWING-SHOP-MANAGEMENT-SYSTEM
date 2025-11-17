
<%@page import="overview.SalesOverviewDao"%>
<%@page import="product.ProductDAO"%>
<%@page import="product.Product"%>
<%@page import="cart.Cart"%>
<%@page import="java.util.List"%>
<%@page import="cart.CartDAO"%>
<%@page import="order.OrderDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, db.DBConn, user.UserDAO"%>
<jsp:useBean id="checkout" class="order.Order" scope="request"/>
<jsp:setProperty name="checkout" property="userID" value='<%=Integer.parseInt(request.getParameter("userID"))%>'/>
<jsp:setProperty name="checkout" property="productID" value='<%=request.getParameter("productID")%>'/>
<jsp:setProperty name="checkout" property="productDesc" value='<%=request.getParameter("productDesc")%>'/>
<jsp:setProperty name="checkout" property="firstName" value='<%=request.getParameter("firstname")%>'/>
<jsp:setProperty name="checkout" property="lastName" value='<%=request.getParameter("lastname")%>'/>
<jsp:setProperty name="checkout" property="orderAddress" value='<%=request.getParameter("address")%>'/>
<jsp:setProperty name="checkout" property="orderAddress2" value='<%=request.getParameter("address2")%>'/>
<jsp:setProperty name="checkout" property="orderState" value='<%=request.getParameter("state")%>'/>
<jsp:setProperty name="checkout" property="orderZip" value='<%=Integer.parseInt(request.getParameter("orderZip"))%>'/>
<jsp:setProperty name="checkout" property="orderPaymentMethod" value='<%=request.getParameter("paymentMethod")%>'/>
<jsp:setProperty name="checkout" property="orderShippingOption" value='<%=request.getParameter("shippingOption")%>'/>
<jsp:setProperty name="checkout" property="grandTotal" value='<%=request.getParameter("grandTotal")%>'/>

<%  int userId = (Integer) session.getAttribute("userId");
    CartDAO cartdao = new CartDAO();
    List<Cart> cart = cartdao.retrieveAllCartByUserID(userId);
    ProductDAO productdao = new ProductDAO();
    List<Product> product = productdao.retrieveProductBasedOnCart();
    String[] productCat = new String[cart.size()];
    int[] productQuan = new int[cart.size()];
    
   for (int i = 0; i < cart.size(); i++) {
       productCat[i] = product.get(i).getProductCategory();
       productQuan[i] = cart.get(i).getQuantity();
   } %>
    
<c:forEach var="cat" items="${productCat}" varStatus="status">
    <c:set target="${sales}" property="productCat[${status.index}]" value="${cat}" />
     <c:set target="${sales}" property="productQuan[${status.index}]" value="${productQuan[status.index]}"
</c:forEach>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">

    </head>
    <body>
        <%
            String del = request.getParameter("userID"); // assume "age" is the parameter name for the integer value
            int delete = Integer.parseInt(del);
            DBConn database = new DBConn();
            OrderDAO orderdao = new OrderDAO();
            SalesOverviewDao salesdao = new SalesOverviewDao();
            int result1 = orderdao.addOrder(checkout);
            int result2 = cartdao.deleteCart(delete);
            int result3 = salesdao.addSales(productCat, productQuan);
            
            if (result1+result2+result3 > 0) {
                out.println("<script type=\"text/javascript\">");
                out.println("alert(\"Payment Success\")");
                out.println("</script>");
                RequestDispatcher rd = request.getRequestDispatcher("customer-order-view.jsp");
                rd.include(request, response);
            }
            database.closeConnection();
        %>
    </body>
</html>
