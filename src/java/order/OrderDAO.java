/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package order;

import db.DBConn;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import product.Product;
import order.Order;

/**
 *
 * @author ariff
 */
public class OrderDAO {

    private final Connection connection;
    private int result;

    public OrderDAO() {
        connection = DBConn.getConnection();
    }

    public List<Order> retrieveAllOrder() {
        List<Order> allOrder = new ArrayList<Order>();
        Order All;

        try {
            Statement myStatement = connection.createStatement();
            String myQuery = "select * from orders";
            ResultSet myRs = myStatement.executeQuery(myQuery);
            while (myRs.next()) {
                All = new Order();
               All.setOrderID(myRs.getInt(1));
                All.setUserID(myRs.getInt(2));
                All.setProductID(myRs.getString(3));
                All.setproductDesc(myRs.getString(4));
                All.setFirstName(myRs.getString(5));
                All.setLastName(myRs.getString(6));
                All.setOrderPaymentMethod(myRs.getString(7));
                All.setDate(myRs.getDate(8));
                All.setOrderAddress(myRs.getString(9));
                All.setOrderAddress2(myRs.getString(10));
                All.setOrderState(myRs.getString(11));
                All.setOrderZip(myRs.getInt(12));
                All.setOrderShippingOption(myRs.getString(13));
                All.setGrandTotal(myRs.getString(14));
                All.setOrderStatus(myRs.getString(15));
                allOrder.add(All);
            }
        } catch (Exception e) {
            System.out.println("Exception is ;" + e);
        }
        return allOrder;
    }
    
    public List<Order> retrieveAllOrderByUserID(int userID) {
        List<Order> allOrder = new ArrayList<Order>();
        Order All;

        try {
            Statement myStatement = connection.createStatement();
            String myQuery = "select * from orders where userID=" + userID;
            ResultSet myRs = myStatement.executeQuery(myQuery);
            while (myRs.next()) {
                All = new Order();
                All.setOrderID(myRs.getInt(1));
                All.setUserID(myRs.getInt(2));
                All.setProductID(myRs.getString(3));
                All.setproductDesc(myRs.getString(4));
                All.setFirstName(myRs.getString(5));
                All.setLastName(myRs.getString(6));
                All.setOrderPaymentMethod(myRs.getString(7));
                All.setDate(myRs.getDate(8));
                All.setOrderAddress(myRs.getString(9));
                All.setOrderAddress2(myRs.getString(10));
                All.setOrderState(myRs.getString(11));
                All.setOrderZip(myRs.getInt(12));
                All.setOrderShippingOption(myRs.getString(13));
                All.setGrandTotal(myRs.getString(14));
                All.setOrderStatus(myRs.getString(15));
                allOrder.add(All);
            }
        } catch (Exception e) {
            System.out.println("Exception is ;" + e);
        }
        return allOrder;
    }

    public Order retrieveById(int orderID) {
        Order order = new Order();
        try {
            Statement myStatement = connection.createStatement();
            String myQuery = "select * from orders where orderID=" + orderID;
            ResultSet myRs = myStatement.executeQuery(myQuery);
            while (myRs.next()) {
                order.setOrderID(myRs.getInt(1));
                order.setUserID(myRs.getInt(2));
                order.setProductID(myRs.getString(3));
                order.setproductDesc(myRs.getString(4));
                order.setFirstName(myRs.getString(5));
                order.setLastName(myRs.getString(6));
                order.setOrderPaymentMethod(myRs.getString(7));
                order.setDate(myRs.getDate(8));
                order.setOrderAddress(myRs.getString(9));
                order.setOrderAddress2(myRs.getString(10));
                order.setOrderState(myRs.getString(11));
                order.setOrderZip(myRs.getInt(12));
                order.setOrderShippingOption(myRs.getString(13));
                order.setGrandTotal(myRs.getString(14));
                order.setOrderStatus(myRs.getString(15));
            }
        } catch (Exception e) {
            System.out.println("Exception is :" + e);
        }
        return order;
    }

    public Order retrieveByUser(int userID) {
        Order order = new Order();
        try {
            Statement myStatement = connection.createStatement();
            String myQuery = "select * from orders where userID=" + userID;
            ResultSet myRs = myStatement.executeQuery(myQuery);
            while (myRs.next()) {
                order.setOrderID(myRs.getInt(1));
                order.setOrderPaymentMethod(myRs.getString(2));
                order.setDate(myRs.getDate(3));
                order.setOrderAddress(myRs.getString(4));
                order.setOrderShippingOption(myRs.getString(5));
                order.setOrderStatus(myRs.getString(6));
            }
        } catch (Exception e) {
            System.out.println("Exception is :" + e);
        }
        return order;
    }

    public Product retrieveByCategory(String productCategory) {
        Product product = new Product();
        try {
            Statement myStatement = connection.createStatement();
            String myQuery = "select * from product where productCategory=" + productCategory;
            ResultSet myRs = myStatement.executeQuery(myQuery);
            while (myRs.next()) {
                product.setProductID(myRs.getString(1));
                product.setProductName(myRs.getString(2));
                product.setProductCategory(myRs.getString(3));
                product.setProductPrice(myRs.getInt(4));
                product.setProductCondition(myRs.getString(5));
                product.setTotalStock(myRs.getString(6));
                product.setProductDesc(myRs.getString(7));
            }
        } catch (Exception e) {
            System.out.println("Exception is :" + e);
        }
        return product;
    }

    public int updateOrder(Order order) {
        try {
            String mySqlQuery = "update orders set orderStatus=? where orderID=?";
            PreparedStatement myPs = connection.prepareStatement(mySqlQuery);
            myPs.setString(1, order.getOrderStatus());
            myPs.setInt(2, order.getOrderID());
            result = myPs.executeUpdate();
        } catch (Exception e) {
            System.out.println("Exception is :" + e);
        }
        return result;
    }

    public int addOrder(Order order) {
        try {
            String mySqlQuery = "insert into orders(orderID, userID, productID, product_desc, firstName, lastName, orderPaymentMethod, orderAddress, orderAddress2, orderState, orderZip, orderShippingOption, grandTotal, orderStatus,Day)"
                    + " values(?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)";
            PreparedStatement myPs = connection.prepareStatement(mySqlQuery);
            myPs.setInt(1,0);
            myPs.setInt(2, order.getUserID());
            myPs.setString(3, order.getProductID());
            myPs.setString(4, order.getproductDesc());
            myPs.setString(5, order.getFirstName());
            myPs.setString(6, order.getLastName());
            myPs.setString(7, order.getOrderPaymentMethod());
            myPs.setString(8, order.getOrderAddress());
            myPs.setString(9, order.getOrderAddress2());
            myPs.setString(10, order.getOrderState());
            myPs.setInt(11, order.getOrderZip());
            myPs.setString(12, "Express Delivery");
            myPs.setString(13, order.getGrandTotal());
            myPs.setString(14, "Pending");
            // Get the current day
            LocalDate currentDate = LocalDate.now();
            DayOfWeek dayOfWeek = currentDate.getDayOfWeek();
            String day = dayOfWeek.toString();
            myPs.setString(15, day);
            //EXECUTE
            result = myPs.executeUpdate();
        } catch (Exception e) {
            System.out.println("Exception is :" + e);
        }
        return result;
    }
}
