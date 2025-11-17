<%@page import="java.util.Base64"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.util.List"%>
<%@page import="product.Product"%>
<%@page import="product.Product"%>
<%@page import="product.ProductDAO"%>
<%@page import="user.User"%>
<%@page import="user.UserDAO"%>
<!DOCTYPE html>
<html lang="en">
    <!-- Basic -->

    <head>
        <meta charset="utf-8">
        <meta http-equiv="X-UA-Compatible" content="IE=edge">

        <!-- Mobile Metas -->
        <meta name="viewport" content="width=device-width, initial-scale=1">

        <!-- Site Metas -->
        <title>Nozhaar Empire Curtain</title>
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

        <!--[if lt IE 9]>
          <script src="https://oss.maxcdn.com/libs/html5shiv/3.7.0/html5shiv.js"></script>
          <script src="https://oss.maxcdn.com/libs/respond.js/1.4.2/respond.min.js"></script>
        <![endif]-->

    </head>

    <%
        String username = (String) session.getAttribute("username");
    %>

    <style>
        .dropbtn {
            background-color: #f2f2f2;
            color: black;
            padding: 10px;
            font-size: 16px;
            border: none;
            cursor: pointer;
        }

        .dropbtn:hover, .dropbtn:focus {
            background-color: #b3e0ff;
        }

        .dropdown {
            position: relative;
            display: inline-block;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: #e6e6e6;
            min-width: 160px;
            overflow: auto;
            box-shadow: 0px 8px 10px 0px rgba(0,0,0,0.2);
            z-index: 1;
        }

        .dropdown-content a {
            color: black;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
        }

        .dropdown a:hover {background-color: #ddd;}

        .show {display: block;}



       li a {
           
            color: white;
            text-align: center;
            text-decoration: none;
        }


        li a:hover {
            background-color: #111;
        }
        #myInput {
            background-position: 10px 10px;
            background-repeat: no-repeat;
            width:50%;
            font-size: 16px;
            padding: 12px 20px 12px 40px;
            border: 10px solid #ddd;
            margin-bottom: 12px;
        }

        .container{
            max-width: 1500px;
        }
        .table>thead>tr.names>th{
            border-bottom: 5px;
        }
        .table>tbody>tr.item>td{
            padding-bottom: 40px;
            padding-top: 40px;
            vertical-align: middle;
        }
        .table>tfoot>tr.no-border>td{
            border-top: 0 none;
            padding-top: 40px;
        }
        .img-product{
            padding-top: 50px;
        }
        td {
            text-align: center;
            vertical-align: middle;
        }

        th {
            text-align: center;
            vertical-align: middle;
        }


    </style>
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
                                        <i class="fab fa-opencart"></i> Get your favourite items here!
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                        <% if (session.getAttribute("username") != null) { %>
                    <div class="our-link">
                        <ul>
                            <li><a href="account-details.jsp">My Account : <%=username%></a></li>
                            <li><a href="logout.jsp">Logout</a></li>
                        </ul>
                    </div>
                <% } else { %>
                    <div class="our-link">
                        <ul>
                            <li><a href="login.jsp">Login</a></li>
                            <li><a href="admin-login.jsp">Admin</a></li>
                        </ul>
                    </div>
                <% } %>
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
                        <a class="navbar-brand" href="home.jsp"><img src="images/logo.png" class="logo" alt=""></a>
                    </div>
                    <!-- End Header Navigation -->

                    <!-- Collect the nav links, forms, and other content for toggling -->
                    <div class="collapse navbar-collapse" id="navbar-menu">
                        <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                            <li class="nav-item active"><a class="nav-link" href="index.jsp">Home</a></li>
                            <li class="dropdown">
                                <a href="product.jsp" class="nav-link dropdown-toggle arrow" data-toggle="dropdown">Product</a>
                                <ul class="dropdown-menu">
                                    <li><a href="product-detail-curtain.jsp">Curtains</a></li>
                                    <li><a href="product-detail-blinds.jsp">Blinds</a></li>
                                    <li><a href="product-detail-rails.jsp">Rails</a></li>
                                </ul>
                            </li>
                            <% if (session.getAttribute("username") != null) { %>
                            <li class="dropdown">
                                <a  class="nav-link dropdown-toggle arrow" data-toggle="dropdown">Account</a>
                                <ul class="dropdown-menu">
                                    <li><a href="account-details.jsp">My Account</a></li>
                                    <li><a href="cart.jsp">My Cart</a></li>
                                </ul>
                            </li>
                            <% }  %>
                            <li class="nav-item"><a class="nav-link" href="#about">Our Service</a></li>
                            <li class="nav-item"><a class="nav-link" href="#about">Contact Us</a></li>
                        </ul>
                    </div>
                    <!-- /.navbar-collapse -->

                    <!-- Start Atribute Navigation -->
                    <div class="attr-nav">
                        <ul>
                            <li class="search"><a href="#"><i class="fa fa-search"></i></a></li>
                            <li class="side-menu"><a href="#">
                                    <i class="fa fa-shopping-bag"></i>
                                    <span class="badge"></span>
                                </a></li>
                        </ul>
                    </div>
                    <!-- End Atribute Navigation -->
                </div>
            </nav>
            <!-- End Navigation -->
        </header>
        <!-- End Main Top -->
                <!-- Collect the nav links, forms, and other content for toggling -->
               <div class="collapse navbar-collapse" id="navbar-menu">
                        <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                            <li class="nav-item active"><a class="nav-link" href="homepage.jsp">Home</a></li>
                            <li class="dropdown">
                                <a href="product.jsp" class="nav-link dropdown-toggle arrow" data-toggle="dropdown">Product</a>
                                <ul class="dropdown-menu">
                                    <li><a href="product-detail-curtain.jsp">Curtains</a></li>
                                    <li><a href="product-detail-blinds.jsp">Blinds</a></li>
                                    <li><a href="product-detail-rails.jsp">Rails</a></li>
                                </ul>
                            </li>
                            <li class="dropdown">
                                <a  class="nav-link dropdown-toggle arrow" data-toggle="dropdown">Account</a>
                                <ul class="dropdown-menu">
                                    <li><a href="account-details.jsp">My Account</a></li>
                                    <li><a href="cart.jsp">My Cart</a></li>
                                    <li><a href="checkout.jsp">Checkout</a></li>
                                </ul>
                            </li>
                            <li class="nav-item"><a class="nav-link" href="#about">Our Service</a></li>
                            <li class="nav-item"><a class="nav-link" href="#about">Contact Us</a></li>
                        </ul>
                    </div>
                    <!-- /.navbar-collapse -->

                    <!-- Start Atribute Navigation -->
                    <div class="attr-nav">
                        <ul>
                            <li class="search"><a href="#"><i class="fa fa-search"></i></a></li>
                            <li class="side-menu"><a href="#">
                                    <i class="fa fa-shopping-bag"></i>
                                    <span class="badge"></span>
                                </a></li>
                        </ul>
                    </div>
                    <!-- End Atribute Navigation -->
                <!-- /.navbar-collapse -->

            </div>
        </nav>
        <!-- End Navigation -->
        <table id="myTable" class="table table-responsive">
            <thead>
                <tr class="names">
                    <th>Name</th>
                                <th>Category</th>
                                <th>Price(RM)/meter</th>
                                <th>Material</th>
                                <th style="width: 59.9%;">Description</th>
                                <th>Image</th>
                                <th>Action</th>
                </tr>
            </thead>

            <%
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/fyp_zira", "root", "admin");
                    Statement st = con.createStatement();
                    String sql = "SELECT * FROM product where productCategory = 'Rails'";
                    ResultSet rs = st.executeQuery(sql);
                    while (rs.next()) {
                        String id = rs.getString("productID");
                        String name = rs.getString("productName");
                        String category = rs.getString("productCategory");
                        String price = rs.getString("productPrice");
                        String condition = rs.getString("productCondition");
                        String stock = rs.getString("totalStock");
                        String desc = rs.getString("productDesc");
                        byte[] imageData = rs.getBytes("productimage");
                        String base64Image = Base64.getEncoder().encodeToString(imageData);
            %>

            <tr>
                <td><%=name%></td>
                <td><%=category%></td>
                <td><%=price%></td>
                <td><%=condition%></td>
                <td style="width: 59.9%;"><%=desc%></td>
                <td><img src="data:image/jpeg;base64,<%=base64Image%>" width="100" height="100" /></td>
                
                 <td><button class="add-to-cart-btn" onclick="window.location.href='cart-add.jsp?id=<%=id%>'">Add to Cart</button></td>

                    <%
                            }
                        } catch (Exception e) {
                            out.println(e);
                        }
                    %>
            </tr>
        </table>
        <!-- End Shop Page -->

        <!-- Start Footer  -->
        <footer>
            <div class="footer-main" id="about">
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

        <script>
            function myFunction() {
                var input, filter, table, tr, td, i, txtValue;
                input = document.getElementById("myInput");
                filter = input.value.toUpperCase();
                table = document.getElementById("myTable");
                tr = table.getElementsByTagName("tr");
                for (i = 0; i < tr.length; i++) {
                    td = tr[i].getElementsByTagName("td")[0];
                    if (td) {
                        txtValue = td.textContent || td.innerText;
                        if (txtValue.toUpperCase().indexOf(filter) > -1) {
                            tr[i].style.display = "";
                        } else {
                            tr[i].style.display = "none";
                        }
                    }
                }
            }

            /* When the user clicks on the button, 
             toggle between hiding and showing the dropdown content */
            function myDrpdwn() {
                document.getElementById("myDropdown").classList.toggle("show");
            }

            // Close the dropdown if the user clicks outside of it
            window.onclick = function (event) {
                if (!event.target.matches('.dropbtn')) {
                    var dropdowns = document.getElementsByClassName("dropdown-content");
                    var i;
                    for (i = 0; i < dropdowns.length; i++) {
                        var openDropdown = dropdowns[i];
                        if (openDropdown.classList.contains('show')) {
                            openDropdown.classList.remove('show');
                        }
                    }
                }
            }
        </script>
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
        <script src="js/jquery-ui.js"></script>
        <script src="js/jquery.nicescroll.min.js"></script>
        <script src="js/form-validator.min.js"></script>
        <script src="js/contact-form-script.js"></script>
        <script src="js/custom.js"></script>
    </body>

</html>