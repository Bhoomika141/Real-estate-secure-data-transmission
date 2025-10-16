<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="userpage.aspx.cs" Inherits="SecureDataStorage.userpage" %>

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
                            <a class="nav-link text-white active fw-bold text-decoration-underline link-offset-3" aria-current="page" href="userpage.aspx">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="fileupload.aspx">File Upload</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="managemyfiles.aspx">Manage My Files</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="login.aspx">Logout</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <h2 class="mt-5 text-center text-white fw-bold text-decoration-underline link-offset-2 text-capitalize">Welcome to Homepage</h2>

        <div class="container py-5 ">

            <div class="card rounded bg-transparent text-black border-0 shadow-none">
                <div class="card-body p-md-4 py-4 mx-md-4 mx-2 text-center">

                    <a href="download.aspx" class="btn btn-light shadow-none mt-4">Click here to download the file.</a>


                </div>
            </div>
        </div>

        <div class="flex-grow-1"></div>


        <footer class="bg-primary text-uppercase text-white text-center border-top border-white">
            © Real Estate Data Sharing. All Rights Reserved
            <script>document.write(new Date().getFullYear());</script>
        </footer>

    </div>

    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/bootstrap.js"></script>
</body>
</html>
