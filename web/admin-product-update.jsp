<%@page import="com.mysql.cj.jdbc.Blob"%>
<%@page import="java.util.Base64"%>
<%@page import="admin.Admin"%>
<%@page import="admin.AdminDAO"%>
<%@page import="product.Product"%>
<%@page import="product.ProductDAO"%>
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

        String productID = request.getParameter("id");
        ProductDAO productdao = new ProductDAO();
        Product product = productdao.retrieveById(productID);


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
                                        <i class="fab fa-opencart"></i> Get your favourite items here!
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-6 col-md-6 col-sm-12 col-xs-12">
                        <div class="our-link">
                            <ul>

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
                        <a class="navbar-brand" href="home.jsp"><img src="images/logo.png" class="logo" alt=""></a>
                    </div>
                    <!-- End Header Navigation -->

                    <!-- Collect the nav links, forms, and other content for toggling -->
                    <div class="collapse navbar-collapse" id="navbar-menu">
                        <ul class="nav navbar-nav ml-auto" data-in="fadeInDown" data-out="fadeOutUp">
                            <li class="nav-item active"><a class="nav-link" href="admin-home.jsp">Home</a></li>
                            <li class="dropdown megamenu-fw">
                                <a href="product.jsp" class="nav-link dropdown-toggle arrow" data-toggle="dropdown">Manage Product</a>
                            </li>
                            <li class="dropdown">
                                <a href="account-profile.jsp" class="nav-link dropdown-toggle arrow" data-toggle="dropdown">Manage Order</a>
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

        <!-- Start Top Search -->
        <div class="top-search">
            <div class="container">
                <div class="input-group">
                    <span class="input-group-addon"><i class="fa fa-search"></i></span>
                    <input type="text" class="form-control" placeholder="Search">
                    <span class="input-group-addon close-search"><i class="fa fa-times"></i></span>
                </div>
            </div>
        </div>
        <!-- End Top Search -->

        <!--Main Section-->
        <div style="border: 1px solid gray;
             padding: 100px;">
            <h1 style="text-align: center;
                text-transform: uppercase; font-size: 50px; text-shadow: 0 0 10px #000000, 0 0 5px #000000;
                color: white;">Nozhaar Empire Curtain<br>UPDATE PRODUCT</h1>
            <div style="width: 500px;margin: auto;">
                <form class="needs-validation bg-white p-4" novalidate action="AdminUpdateServlet" method="post" enctype="multipart/form-data">
                        <%
                            Blob imageBlob = product.getProductImage();
                            byte[] imageData = imageBlob.getBytes(1, (int) imageBlob.length());
                            String base64Image = Base64.getEncoder().encodeToString(imageData);
                        %>
                   <div class="mb-3" style="text-align: center;">
                    <td ><img src="data:image/jpeg;base64,<%=base64Image%>" width="150" height="150" /></td>
                    </div>
                    <div class="mb-3">
                        <label for="productID">ID *</label>
                        <input type="text" name="productID" class="form-control" id="productID" value="<%=product.getProductID()%>" readonly="readonly">
                    </div>
                    <div class="mb-3">
                        <label for="productName">Name *</label>
                        <input type="text" name="productName" class="form-control" id="productName" value="<%=product.getProductName()%>">
                    </div>
                    <div class="mb-3">
                        <label for="productName">Category *</label>
                        <select type="text" name="productCategory" class="form-control" id="productCategory" value="<%=product.getProductCategory()%>">
                        <option value="Curtain">Curtain</option>
                        <option value="Blinds">Blinds</option>
                        <option value="Rails">Rails</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label for="productPrice">Price per meters *</label>
                        <input type="int" name="productPrice" class="form-control" id="productPrice" value="<%=product.getProductPrice()%>" >
                    </div>
                    <div class="mb-3">
                        <label for="productCondition">Material *</label>
                        <select type="text" name="productCondition" class="form-control" id="productCondition" value="<%=product.getProductCondition()%>" >
                        <option value="Linen">Linen</option>
                            <option value="Cotton">Cotton</option>
                            <option value="Polyester">Polyester</option>
                            <option value="Silk">Silk</option>
                            <option value="Velvet">Velvet</option>
                            <option value="-">-</option></select>
                    </div>
                    <div class="mb-3">
                        <label for="totalStock">Stock (Meters) *</label>
                        <input type="text" name="totalStock" class="form-control" id="totalStock" value="<%=product.getTotalStock()%>" >
                    </div>
                    <div class="mb-3">
                        <label for="productDesc">Description *</label>
                        <input type="text" name="productDesc" class="form-control" id="productDesc" value="<%=product.getProductDesc()%>" >
                    </div>
                    
                    <div class="mb-3">
                        <label for="productImage">Image *</label>
                        <input type="file" name="productImage" class="form-control" id="productImage" placeholder="" value="<%=product.getProductImage()%> required>
                        <div class="invalid-feedback"> Please enter. </div>
                          <input type="submit" class="ml-auto btn hvr-hover" value="Update">
                    </div>

                    
                </form><br><br>
                <br><br>
            </div>
        </div>
        <!--End of Main Section-->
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

</html>