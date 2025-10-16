<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="SecureDataStorage.register" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <title>Secure Data Sharing</title>
    <meta charset="utf-8">
    <meta name="author" content="pixelhint.com">
    <meta name="description" content="Sublime Stunning free HTML5/CSS3 website template" />
    <link rel="stylesheet" type="text/css" href="css/bootstrap.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.1.1/css/all.min.css" />



    <script type="text/javascript" src="js/jquery.js"></script>
    <script>
        $(document).ready(function () {
            $("#phone").change(function () {
                var phone = document.getElementById('phone').value;
                var intRegex = /^(7|8|9)[0-9]{9}$/;
                if ((phone.length < 6) || (!intRegex.test(phone))) {
                    alert('Please enter a valid phone number.');
                    $("#phone").focus();
                    return false;
                }
            });
        });
    </script>
    <script>
        $(document).ready(function () {
            $("#mailid").change(function () {
                var email = document.getElementById('mailid').value;
                var emailReg = /^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
                if (!emailReg.test(email) || email == '') {
                    alert('Please enter a valid email id.');
                    $("#mailid").focus();
                    return false;
                }
            });
        });
    </script>
    <script>
        $(document).ready(function () {
            $("#name").change(function () {
                document.getElementById('uname').value = document.getElementById('name').value + Math.floor((Math.random() * 900) + 1);

            });
        });
    </script>
    <script>
        $(document).ready(function () {
            $("#age").change(function () {
                var age = document.getElementById('age').value;
                var regage = /^[0-9]{2}$/;
                if (!regage.test(age)) {
                    alert("invalid age");

                    $("#age").focus();
                }
            });
        });
    </script>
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
                            <a class="nav-link text-white active fw-bold text-decoration-underline link-offset-3" href="register.aspx">Register</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="login.aspx">Login</a>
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

                                        <h4 class="mb-5 text-center text-dark fw-bold text-decoration-underline link-offset-2 text-capitalize">Welcome to the signup page</h4>

                                        <div class="row gy-3">

                                            <div class="col-md-12">
                                                <label for="name" class="form-label">Name :</label>
                                                <input type="text" name="name" id="name" placeholder="Enter your name" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="pswd" class="form-label">Enter Desired Password :</label>
                                                <input type="password" name="pswd" id="pswd" placeholder="Enter desired password" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="cpswd" class="form-label">Confirm Password :</label>
                                                <input type="password" name="cpswd" id="cpswd" placeholder="Confirm password" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="uname" class="form-label">Enter Desired Username :</label>
                                                <input type="text" name="uname" id="uname" placeholder="Enter desired username" class="form-control shadow-none border border-primary" runat="server" readonly="readonly">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="age" class="form-label">Age :</label>
                                                <input type="text" name="age" id="age" placeholder="Enter your age" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="mailid" class="form-label">Email Id :</label>
                                                <input type="text" name="mailid" id="mailid" placeholder="Enter your mail id" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="gender" class="form-label">Gender :</label>
                                                <select name="gender" id="gender" class="form-select shadow-none border border-primary" runat="server">
                                                    <option>--Select--</option>
                                                    <option>Male</option>
                                                    <option>Female</option>
                                                </select>
                                            </div>

                                            <div class="col-md-12">
                                                <label for="phone" class="form-label">Phone Number :</label>
                                                <input type="text" name="phone" id="phone" placeholder="Enter your phone number" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12 mt-4 d-flex gap-4">
                                                <input id="reset" type="button" value="Reset" runat="server" onserverclick="Reset" class="btn btn-danger shadow-none w-100" />
                                                <input id="login" type="button" value="Submit" runat="server" onserverclick="Submit" class="btn btn-primary shadow-none w-100" />
                                            </div>


                                        </div>

                                        <div class="text-center mt-3">
                                            <a href="login.aspx" class="text-decoration-none d-flex align-items-center gap-2 justify-content-center fs-5">Login Page <i class="fa-solid fa-circle-arrow-right"></i></a>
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

    <script type="text/javascript" src="js/bootstrap.js"></script>
</body>
</html>
