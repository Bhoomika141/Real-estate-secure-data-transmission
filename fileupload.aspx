<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="fileupload.aspx.cs" Inherits="SecureDataStorage.fileupload" %>

<!DOCTYPE html>
<html lang="en">
<head>
	<title>Secure Data Sharing</title>
	<meta charset="utf-8">
	<meta name="author" content="pixelhint.com">
	<meta name="description" content="Sublime Stunning free HTML5/CSS3 website template"/>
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
                            <a class="nav-link text-white" aria-current="page" href="userpage.aspx">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white active fw-bold text-decoration-underline link-offset-3" href="fileupload.aspx">File Upload</a>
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




        <div class="container py-5 my-auto">

            <form id="form1" runat="server">
                <div class="row d-flex justify-content-center align-items-center">
                    <div class="col-md-7">
                        <div class="card rounded text-black border-primary-subtle shadow-sm">
                            <div class="row g-0">
                                <div class="col-md-12 d-flex align-items-center">
                                    <div class="card-body p-md-4 py-4 mx-md-4 mx-2">

                                        <h4 class="mb-5 text-center text-dark fw-bold text-decoration-underline link-offset-2 text-capitalize">File Upload</h4>

                                          <div class="row gy-3">

                                            <div class="col-md-12">
                                                <label for="docname" class="form-label">Document Name :</label>
                                                <input type="text" name="docname" id="docname" placeholder="Document Name" class="form-control shadow-none border border-primary" runat="server">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="docid" class="form-label">Document ID :</label>
                                                <input type="text" name="docid" id="docid" placeholder="Document ID" class="form-control shadow-none border border-primary" runat="server" readonly="readonly">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="uploadedby" class="form-label">Uploaded By :</label>
                                                <input type="text" name="uploadedby" id="uploadedby" placeholder="Uploaded By" class="form-control shadow-none border border-primary" runat="server" readonly="readonly">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="uploadeddate" class="form-label">Uploaded Date :</label>
                                                <input type="text" name="uploadeddate" id="uploadeddate" placeholder="Uploaded Date" class="form-control shadow-none border border-primary" runat="server" readonly="readonly">
                                            </div>

                                            <div class="col-md-12">
                                                <label for="FileUpload1" class="form-label">Upload Document :</label>
                                                <asp:FileUpload ID="FileUpload1" CssClass="form-control shadow-none border border-primary" runat="server" />
                                            </div>

                                            <div class="col-md-12">
                                                <label for="author" class="form-label">Author of Document :</label>
                                                <input type="text" name="author" id="author" placeholder="Author of Document" class="form-control shadow-none border border-primary" runat="server" >
                                            </div>
                                              
                                            <div class="col-md-12 mt-4 d-flex gap-4">
                                                <input id="reset" type="button" value="Reset" runat="server" onserverclick="Reset" class="btn btn-danger shadow-none w-100" />
                                                <input id="upload" type="button" value="Upload" runat="server" onserverclick="Upload" class="btn btn-primary shadow-none w-100" />
                                            </div> 

                                            </div>  
                 
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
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