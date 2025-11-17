/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package overview;

import db.DBConn;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.time.LocalDate;
import java.sql.Date;
import java.time.DayOfWeek;

/**
 *
 * @author thesp
 */
public class SalesOverviewDao extends HttpServlet {
    
    private final Connection connection;
    private int result;

    public SalesOverviewDao() {
        connection = DBConn.getConnection();
    }

public int addSales(String[] productCat, int[] productQuan) {
    try {
        String mySqlQuery = "INSERT INTO sales (ProductCat, Quantity) VALUES (?, ?)";
        PreparedStatement myPs = connection.prepareStatement(mySqlQuery);

        // Iterate over the product categories and quantities and add them to the SQL statement
        for (int i = 0; i < productCat.length; i++) {
            myPs.setString(1, productCat[i]);
            myPs.setInt(2, productQuan[i]);

            myPs.addBatch();  // Add the statement to the batch

        }


        myPs.executeBatch();  // Execute the batch of statements
        
        result = 0;
        System.out.println(productCat.length);
    } catch (Exception e) {
        System.out.println("Exception: " + e);
    }
    return result;
}


    public SalesOverview retrieveSalesOverview() {
    SalesOverview salesOverview = new SalesOverview();

    try {
        Statement myStatement = connection.createStatement();
        
        // Retrieve total sales revenue
        String revenueQuery = "SELECT SUM(grandtotal) AS totalRevenue FROM orders";
        ResultSet revenueRs = myStatement.executeQuery(revenueQuery);
        if (revenueRs.next()) {
            salesOverview.setTotalRevenue(revenueRs.getDouble("totalRevenue"));
        }
        revenueRs.close();
        
         // Retrieve units sold
        String unitsSoldQuery = "SELECT SUM(Quantity) AS totalUnitsSold FROM sales";
        ResultSet unitsSoldRs = myStatement.executeQuery(unitsSoldQuery);
        if (unitsSoldRs.next()) {
            salesOverview.setTotalUnitsSold(unitsSoldRs.getInt("totalUnitsSold"));
        }
        unitsSoldRs.close();
        

        // Retrieve top-selling product category
        String topProductCategoryQuery = "SELECT ProductCat, COUNT(*) AS categoryCount " +
                "FROM sales " +
                "GROUP BY ProductCat " +
                "ORDER BY categoryCount DESC " +
                "LIMIT 1";
        ResultSet topProductCategoryRs = myStatement.executeQuery(topProductCategoryQuery);
        if (topProductCategoryRs.next()) {
            salesOverview.setTopSellingProductCategory(topProductCategoryRs.getString("ProductCat"));
        }
        topProductCategoryRs.close();
     
        myStatement.close();
    } catch (Exception e) {
        System.out.println("Exception: " + e);
    }

    return salesOverview;
}


}
