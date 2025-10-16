<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="filerequest.aspx.cs" Inherits="SecureDataStorage.filerequest" %>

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
                            <a class="nav-link text-white" aria-current="page" href="userpage.aspx">Home</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="fileupload.aspx">File Upload</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white active fw-bold text-decoration-underline link-offset-3" href="filerequest.aspx">File Request</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white" href="managerequest.aspx">Manage Request</a>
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
                    <div class="col-md-11">
                        <div class="card rounded text-black border-primary-subtle shadow-sm">
                            <div class="row g-0">
                                <div class="col-md-12 d-flex align-items-center">
                                    <div class="card-body p-md-4 py-4 mx-md-4 mx-2">

                                        <h4 class="mb-5 text-center text-dark fw-bold text-decoration-underline link-offset-2 text-capitalize">Documents in Cloud Uploaded by other users</h4>

                                        <div class="table-responsive">

                                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                                CellPadding="4" DataSourceID="SqlDataSource1"
                                                EmptyDataText="There are no data records to display."
                                                GridLines="None"  OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" EnableModelValidation="True" CssClass="table table-bordered">
                                                <Columns>

                                                    <asp:BoundField DataField="DocId" HeaderText="Id"
                                                        SortExpression="DocId" HeaderStyle-CssClass="table-primary" />
                                                    <asp:BoundField DataField="Filename" HeaderText="Filename" HeaderStyle-HorizontalAlign="Center"
                                                        SortExpression="Filename" HeaderStyle-CssClass="table-primary" />
                                                    <asp:BoundField DataField="UploadedBy" HeaderText="Uploaded By"
                                                        SortExpression="UploadedBy" HeaderStyle-CssClass="table-primary" />
                                                    <asp:BoundField DataField="UploadedDate" HeaderText="Uploaded Date"
                                                        SortExpression="UploadedDate" HeaderStyle-CssClass="table-primary" />
                                                    <asp:BoundField DataField="DocAuthor" HeaderText="Author"
                                                        SortExpression="DocAuthor" HeaderStyle-HorizontalAlign="Center" HeaderStyle-CssClass="table-primary" />
                                                    <asp:ButtonField ButtonType="Button" CommandName="Request" HeaderText="Send Request" ShowHeader="True" Text="File Request" HeaderStyle-CssClass="table-primary" ControlStyle-CssClass="btn btn-primary shadow-none btn-sm" />
                                                </Columns>
                                                <EditRowStyle BackColor="#999999" />
                                                <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                                                <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                                                <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                                                <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />

                                            </asp:GridView>
                                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SecureDbConnectionString %>" SelectCommand=""></asp:SqlDataSource>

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
