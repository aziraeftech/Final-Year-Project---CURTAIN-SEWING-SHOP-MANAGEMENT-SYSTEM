/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package overview;

/**
 *
 * @author thesp
 */
public class SalesOverview {
    private double totalRevenue;
    private int totalUnitsSold;
    private double averageOrderValue;
    private String topSellingProductCategory;
    
    public SalesOverview() {
        // Default constructor
    }
    public SalesOverview(double totalRevenue, int totalUnitsSold, double averageOrderValue, String topSellingProductCategory) {
        this.totalRevenue = totalRevenue;
        this.totalUnitsSold = totalUnitsSold;
        this.averageOrderValue = averageOrderValue;
        this.topSellingProductCategory = topSellingProductCategory;
    }
    
    public double getTotalRevenue() {
        return totalRevenue;
    }
    
    public void setTotalRevenue(double totalRevenue) {
        this.totalRevenue = totalRevenue;
    }
    
    public int getTotalUnitsSold() {
        return totalUnitsSold;
    }
    
    public void setTotalUnitsSold(int totalUnitsSold) {
        this.totalUnitsSold = totalUnitsSold;
    }
    
    public double getAverageOrderValue() {
        return averageOrderValue;
    }
    
    public void setAverageOrderValue(double averageOrderValue) {
        this.averageOrderValue = averageOrderValue;
    }
    
    public String getTopSellingProductCategory() {
        return topSellingProductCategory;
    }
    
    public void setTopSellingProductCategory(String topSellingProductCategory) {
        this.topSellingProductCategory = topSellingProductCategory;
    }
}