<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="SecureDataStorage.login" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Secure Data Sharing</title>
    <meta charset="utf-8">
    <meta name="author" content="pixelhint.com">
    <meta name="description" content="Sublime Stunning free HTML5/CSS3 website template" />
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css" />

</head>
<body>
    <div class="min-vh-100 d-flex flex-column" style="background: url(img/auth.jpg); background-position: center center; background-size: cover; background-repeat: no-repeat;">


        <nav class="navbar navbar-expand-lg bg-primary">
            <div class="container-fluid">
                <a class="navbar-brand fw-bold text-uppercase text-white" href="#"><i class="fa-solid fa-file-shield"></i> Real Estate Data Sharing</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarSupportedContent">
                    <ul class="navbar-nav ms-auto mb-2 mb-lg-0">
                        <li class="nav-item">
                            <a class="nav-link text-white" aria-current="page" href="index.aspx">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="register.aspx">Register</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white active fw-bold text-decoration-underline link-offset-3" href="login.aspx">Login</a>
                        </li> 
                    </ul>
                </div>
            </div>
        </nav>


        <div class="container py-5 my-auto">

            <form id="form1" runat="server">
                <div class="row d-flex justify-content-center align-items-center">
                    <div class="col-md-7">
                        <div class="card rounded text-black border-primary-subtle shadow-sm">
                            <div class="row g-0">
                                <div class="col-md-12 d-flex align-items-center">
                                    <div class="card-body p-md-4 py-4 mx-md-4 mx-2">

                                        <h4 class="mb-5 text-center text-dark fw-bold text-decoration-underline link-offset-2 text-capitalize">Welcome to the login page</h4>

                                        <div class="row gy-3">


                                            <div class="col-md-12">
                                                <label for="uname" class="form-label">Enter Your Username:</label>
                                                <input type="text" name="uname" id="uname" placeholder="Enter the username" class="form-control shadow-none border border-primary" runat="server">
                                            </div>


                                            <div class="col-md-12">
                                                <label for="pswd" class="form-label">Enter Your Password:</label>
                                                <input type="password" name="pswd" id="pswd" placeholder="Enter the password" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12 mt-4 d-flex gap-4">
                                                <input id="reset" type="button" value="Reset" runat="server" onserverclick="Reset" class="btn btn-danger shadow-none w-100" />
                                                <input id="logi" type="button" value="Submit" runat="server" onserverclick="Login" class="btn btn-primary shadow-none w-100" />
                                            </div>

                                        </div>
                                         


                                        <div class="text-center mt-4 d-flex justify-content-center gap-2">
                                            <a href="register.aspx" class="text-decoration-none d-flex align-items-center gap-2 justify-content-center fs-5">Sign Up Page <i class="fa-solid fa-circle-arrow-right"></i> </a>
                                            | 
                                            <a href="forgotpassword.aspx" class="text-decoration-none d-flex align-items-center gap-2 justify-content-center fs-5">Forgot Password </a>
                                        </div>
                                         


                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
        </div>



        <footer class="bg-primary text-uppercase text-white text-center border-top border-white">
            © Real Estate Data Sharing. All Rights Reserved
            <script>document.write(new Date().getFullYear());</script>
        </footer>

    </div>
    
    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/bootstrap.js"></script>
</body>
</html>
