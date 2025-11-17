
<%@page import="db.DBConn"%>
<%@page import="java.util.Base64"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="com.mysql.cj.jdbc.Blob"%>
<%@page import="java.util.List"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@ page import="java.sql.*" %>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="product.Product"%>
<%@page import="product.ProductDAO"%>
<%@page import="admin.Admin"%>
<%@page import="admin.AdminDAO"%>
<%@page import="overview.SalesOverview"%>
<%@page import="overview.SalesOverviewDao"%>
<!DOCTYPE html>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sales Report</title>
    <script src="https://cdn.plot.ly/plotly-latest.min.js"></script>
    <!-- Include any necessary CSS files or stylesheets -->
</head>


<%@page import="java.util.Base64"%>
<%@page import="java.io.FileOutputStream"%>
<%@page import="com.mysql.cj.jdbc.Blob"%>
<%@page import="java.util.List"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="product.Product"%>
<%@page import="product.ProductDAO"%>
<%@page import="admin.Admin"%>
<%@page import="admin.AdminDAO"%>


<!DOCTYPE html>
<html lang="en">
    <!-- Basic -->

    <head>

        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">

        <!-- Mobile Metas -->
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <!-- Site Metas -->
        <title>Nozhaar Empire Curtain - Home</title>
        <meta name="keywords" content="">
        <meta name="description" content="">
        <meta name="author" content="">

        <!-- Site Icons -->
        <link rel="shortcut icon" href="images/favicon.ico" type="image/x-icon">
        <link rel="apple-touch-icon" href="images/apple-touch-icon.png">

        <!-- Bootstrap CSS -->
        <link rel="stylesheet" href="css/bootstrap.min.css">
        <!-- Site CSS -->
        <link rel="stylesheet" href="css/style.css">
        <!-- Responsive CSS -->
        <link rel="stylesheet" href="css/responsive.css">
        <!-- Custom CSS -->
        <link rel="stylesheet" href="css/custom.css">
        <!-- Button CSS -->
        <link rel="stylesheet" href="css/button.css">

        <!--[if lt IE 9]>
          <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
          <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->

    </head>

    <%
        int adminID = (Integer) session.getAttribute("adminID");
        String adminName = (String) session.getAttribute("adminName");
        AdminDAO admindao = new AdminDAO();
        Admin admin = admindao.retrieveById(adminID);

        ProductDAO productdao = new ProductDAO();
        List<Product> product = productdao.retrieveAllProduct();
    %>

    <body>
        
        <!-- Start Main Top -->
        <div class="main-top">
            <div class="container-fluid">
                <div class="row">
                    <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                        <div class="text-slid-box">
                            <div id="offer-box" class="carouselTicker">
                                <ul class="offer-box">
                                    <li>
                                        <i class="fab fa-opencart"></i> Get your favourite curtains here!
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                        <div class="our-link">
                            <ul>
                                <li><a href="admin-home.jsp">Admin : <%=admin.getAdminName()%></a></li>
                                <li><a href="admin-logout.jsp">Logout</a></li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- End Main Top -->

        <!-- Start Main Top -->
        <header class="main-header">
            <!-- Start Navigation -->
            <nav class="navbar navbar-expand-lg navbar-light bg-light navbar-default bootsnav">
                <div class="container">
                    <!-- Start Header Navigation -->
                    <div class="navbar-header">
                        <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbar-menu" aria-controls="navbars-rs-food" aria-expanded="false" aria-label="Toggle navigation">
                            <i class="fa fa-bars"></i>
                        </button>
                        <a class="navbar-brand" href="admin-home.jsp"><img src="images/logo.png" class="logo" alt=""></a>
                    </div>
                    <!-- End Header Navigation -->

                    <!-- Collect the nav links, forms, and other content for toggling -->
                    <div class="collapse navbar-collapse" id="navbar-menu">
                        <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                            <li class="nav-item active"><a class="nav-link" href="admin-home.jsp">Home</a></li>
                            <li class="dropdown megamenu-fw">
                                <a href="viewProduct.jsp" class="nav-link">Manage Product</a>
                            </li>
                            <li class="dropdown">
                                <a href="admin-order.jsp" class="nav-link"> Manage Order</a>
                            </li>
                            <li class="nav-item"><a class="nav-link" href="viewReport.jsp">Sales Report</a></li>
                        </ul>
                    </div>
                    <!-- /.navbar-collapse -->
                </div>
            </nav>
            <!-- End Navigation -->
        </header>
        <!-- End Main Top -->
        <div style="border: 1px solid gray;
             padding: 50px;">
            <h1 style="text-align: center;
                text-shadow: 0 0 10px #000000, 0 0 5px #000000;
                text-transform: uppercase; font-size: 40px;
                color: white;">Nozhaar Empire Curtain<br>ADMINISTRATION SYSTEM<br>MANAGE PRODUCT</h1>
            <center>
                <div class="container">
                  

    <%
        
    SalesOverviewDao salesOverviewDao = new SalesOverviewDao();
    SalesOverview salesOverview = salesOverviewDao.retrieveSalesOverview();
 
    double totalSalesRevenue = salesOverview.getTotalRevenue();
    int unitsSold = salesOverview.getTotalUnitsSold();
    double averageOrderValue = salesOverview.getAverageOrderValue();
    String topSellingProductCategory = salesOverview.getTopSellingProductCategory();
%>

<div style="background-color: #ffffff; padding: 20px; font-size: 16px; font-family: Arial, sans-serif; ">
    <h2 style="font-size: 24px; font-weight: bold; margin-bottom: 10px; text-transform: uppercase;">Sales Overview</h2>
    <p style="margin-bottom: 5px;">Total Sales Revenue: $<%= String.format("%.2f", totalSalesRevenue) %></p>

    <p style="margin-bottom: 5px;">Units Sold: <%= unitsSold %></p>
    <p style="margin-bottom: 5px;">Top-Selling Product Category: <%= topSellingProductCategory %></p>
</div>

<div style="background-color: #ffffff; padding: 20px; font-size: 16px; font-family: Arial, sans-serif; ">
<h2 style="font-size: 24px; font-weight: bold; margin-bottom: 10px; text-transform: uppercase;">Search Total Sales</h2>
<script>
  // Function to store the selected dates in local storage
  function saveSelectedDates() {
    var startDate = document.getElementById("start").value;
    var endDate = document.getElementById("end").value;

    localStorage.setItem("startDate", startDate);
    localStorage.setItem("endDate", endDate);
  }

  // Function to retrieve the selected dates from local storage and set the input fields
  function setSavedDates() {
    var startDate = localStorage.getItem("startDate");
    var endDate = localStorage.getItem("endDate");

    if (startDate && endDate) {
      document.getElementById("start").value = startDate;
      document.getElementById("end").value = endDate;
    }
  }

  // Function to validate the form before submission
  function validateForm() {
    var startDate = document.getElementById("start").value;
    var endDate = document.getElementById("end").value;

    if (startDate > endDate) {
      alert("End date cannot be before start date");
      return false; // Prevent form submission
    }

    return true; // Allow form submission
  }
</script>
<form action="viewReport.jsp" method="GET" onsubmit="saveSelectedDates(); return validateForm()">
  <label for="start">Start Date:</label>
  <input type="date" id="start" name="startDate" required>

  <label for="end">End Date:</label>
  <input type="date" id="end" name="endDate" required>

  <input type="submit" value="Search">
  <br>
</form>

    
      <%
    String startDate = request.getParameter("startDate");
    String endDate = request.getParameter("endDate");

    if (startDate != null && endDate != null) {
      try {
      Connection conn = DBConn.getConnection();
        // Use the start and end dates in your SQL query to filter the sales data
        String query = "SELECT COUNT(*) AS row FROM orders WHERE date >= ? AND date <= ?";
        PreparedStatement statement = conn.prepareStatement(query);
        statement.setString(1, startDate);
        statement.setString(2, endDate);

        ResultSet resultSet = statement.executeQuery();
        
        // Rest of your code to retrieve and display the sales data
        if (resultSet.next()) {
          int rowCount = resultSet.getInt("row");
          // Display the sales data
          out.println("Number of sales between " + startDate + " and " + endDate + ": " + rowCount);
        } else {
          // No sales data found
          out.println("No sales data available between " + startDate + " and " + endDate);
        }
        
        resultSet.close();
        statement.close();
      } catch (SQLException e) {
        e.printStackTrace();
        // Handle any errors that occur during the database query
        out.println("An error occurred while retrieving the sales data.");
      }
    }
  %>
    <br>
</div>


                    
    <div>
        <h2 style="font-size: 24px; font-weight: bold; text-transform: uppercase; background-color: #ffffff; font-family: Arial, sans-serif; ">Sales Charts and Graphs </h2>
        
        <!-- Line Graph -->
        <div id="lineGraph"></div>
        
        <!-- Bar Chart -->
        <div id="barChart"></div>
        
        <!-- Pie Chart -->
        <div id="pieChart"></div>
        
        <script>
            // JavaScript code to generate and populate the charts using Plotly or any other library
        </script>
    </div>
                </div></center></div>

        <!-- Start Footer  -->
    <footer>
        <div class="footer-main">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-md-12 col-sm-12">
                        <div class="footer-widget">
                            <h4>About Nozhaar Empire Curtain</h4>
                            <p>Unique and flawless curtain design at Nozhaar Empire Curtain. Shop various beautiful and unique curtain design. We also provide window measuring and curtain installing service.
                            </p>
                            <ul>
                                <li><a href="#"><i class="fab fa-facebook" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-twitter" aria-hidden="true"></i></a></li>
                                <li><a href="#"><i class="fab fa-whatsapp" aria-hidden="true"></i></a></li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-12 col-sm-12">
                        <div class="footer-widget">
                            <h4>Location</h4>
                            <p>KUALA IBAI</strong><br>
                    PT 1500, Tingkat 1, Taman zibai Landmark, Jalan Tok Adis, 20400 Kuala Ibai, Terengganu Darul Iman.
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-12 col-sm-12">
                        <div class="footer-link-contact">
                            <h4>Contact Us</h4>
                            <ul>
                                <li>
                                    <p><i class="fas fa-phone-square"></i>Phone: <a href="tel:+1-888705770">019-5130012</a></p>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </footer>
    <!-- End Footer  -->

    <!-- Start copyright  -->
    <div class="footer-copyright">
        <p class="footer-company">All Rights Reserved. &copy; <a href="#">Nozhaar Empire Curtain</a></p>
    </div>
    <!-- End copyright  -->

        <a href="#" id="back-to-top" title="Back to top" style="display: none;">&uarr;</a>

        <!-- ALL JS FILES -->
        <script src="js/jquery-3.2.1.min.js"></script>
        <script src="js/popper.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <!-- ALL PLUGINS -->
        <script src="js/jquery.superslides.min.js"></script>
        <script src="js/bootstrap-select.js"></script>
        <script src="js/inewsticker.js"></script>
        <script src="js/bootsnav.js."></script>
        <script src="js/images-loded.min.js"></script>
        <script src="js/isotope.min.js"></script>
        <script src="js/owl.carousel.min.js"></script>
        <script src="js/baguetteBox.min.js"></script>
        <script src="js/form-validator.min.js"></script>
        <script src="js/contact-form-script.js"></script>
        <script src="js/custom.js"></script>


</body>



<script src="https://cdn.plot.ly/plotly-latest.min.js"></script>
    <script>
<%
    Connection connection = null;
    PreparedStatement statement = null;
    ResultSet resultSet = null;
    int rowMonday = 0, rowTuesday = 0, rowWednesday = 0, rowThursday = 0, rowFriday = 0, rowSaturday = 0, rowSunday = 0;

    try {
        // Load the JDBC driver
        Class.forName("com.mysql.jdbc.Driver");
        
        // Establish the database connection

        connection = DBConn.getConnection();

        // Prepare the SQL statement for each day
        String queryMonday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Monday'";
        String queryTuesday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Tuesday'";
        String queryWednesday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Wednesday'";
        String queryThursday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Thursday'";
        String queryFriday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Friday'";
        String querySaturday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Saturday'";
        String querySunday = "SELECT COUNT(*) AS row FROM `orders` WHERE Day = 'Sunday'";

        // Execute the queries and fetch the results for each day
        statement = connection.prepareStatement(queryMonday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowMonday = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(queryTuesday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowTuesday = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(queryWednesday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowWednesday = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(queryThursday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowThursday = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(queryFriday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowFriday = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(querySaturday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowSaturday = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(querySunday);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowSunday = resultSet.getInt("row");
        }
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // Close the resources
        try { resultSet.close(); } catch (Exception e) { }
        try { statement.close(); } catch (Exception e) { }
        try { connection.close(); } catch (Exception e) { }
    }
%>
   var row_Wednesday = <%= rowWednesday %>;
    var salesData = [
      { day :'Monday', sales: <%= rowMonday %> },
      { day :'Tuesday', sales: <%= rowTuesday %> },
      { day :'Wednesday', sales: <%= rowWednesday %> },
      { day :'Thursday', sales: <%= rowThursday %> },
      { day :'Friday', sales: <%= rowFriday %> },
      { day :'Saturday', sales: <%= rowSaturday %> },
      { day :'Sunday', sales: <%= rowSunday %> }
    ];

    // Extract x-axis values (months)
    var xValues = salesData.map(function(data) {
      return data.day;
    });

    // Extract y-axis values (sales)
    var yValues = salesData.map(function(data) {
      return data.sales;
    });

    // Define line graph data
    var lineGraphData = [
      { x: xValues, y: yValues, type: 'line', name: 'Sales' }
    ];

    // Define line graph layout
    var lineGraphLayout = {
      title: 'Sales Trend',
      xaxis: { title: 'Day' },
      yaxis: { title: 'Sales' }
    };

        Plotly.newPlot('lineGraph', lineGraphData, lineGraphLayout);
        
 // ======================================Generate line graph=====================================================
 <%

    int rowCurtains=0,rowBlinds=0,rowRails=0;

    try {
        // Load the JDBC driver
        Class.forName("com.mysql.jdbc.Driver");
        
        // Establish the database connection
        
                connection = DBConn.getConnection();

        // Prepare the SQL statement for each day
        String queryCurtain = "SELECT COUNT(*) AS row FROM `sales` WHERE ProductCat = 'Rails'";
        String queryBlind = "SELECT COUNT(*) AS row FROM `sales` WHERE ProductCat = 'Blinds'";
        String queryRail = "SELECT COUNT(*) AS row FROM `sales` WHERE ProductCat = 'Curtain'";

        // Execute the queries and fetch the results for each day
        statement = connection.prepareStatement(queryCurtain);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowCurtains = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(queryBlind);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowBlinds = resultSet.getInt("row");
        }
        
        statement = connection.prepareStatement(queryRail);
        resultSet = statement.executeQuery();
        if (resultSet.next()) {
            rowRails = resultSet.getInt("row");
        }
        
    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        // Close the resources
        try { resultSet.close(); } catch (Exception e) { }
        try { statement.close(); } catch (Exception e) { }
        try { connection.close(); } catch (Exception e) { }
    }
%>
        var barChartData = [
            { x: ['Rails', 'Binds', 'Curtain'], y: [ <%= rowRails %>, <%= rowBlinds %>, <%= rowCurtains %>], type: 'bar' }
        ];
        // Example bar chart layout
        var barChartLayout = {
            title: 'Sales by Category',
            xaxis: { title: 'Category' },
            yaxis: { title: 'Sales' }
        };
        // Generate bar chart
        Plotly.newPlot('barChart', barChartData, barChartLayout);

        
  function validateForm() {
    var startDate = document.getElementById("start").value;
    var endDate = document.getElementById("end").value;

    if (endDate < startDate) {
      alert("End date cannot be before the start date");
      return false; // Prevent form submission
    }

    return true; // Allow form submission
  }
</script>

<script>
  // Call the function to set the saved dates when the page loads
  window.onload = setSavedDates;
</script>
</html>
