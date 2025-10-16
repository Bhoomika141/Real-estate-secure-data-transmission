<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="managerequest.aspx.cs" Inherits="SecureDataStorage.managerequest" %>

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
                            <a class="nav-link text-white" href="filerequest.aspx">File Request</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link text-white active fw-bold text-decoration-underline link-offset-3" href="managerequest.aspx">Manage Request</a>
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

                                        <h4 class="mb-5 text-center text-dark fw-bold text-decoration-underline link-offset-2 text-capitalize">Manage request page</h4>

                                        <div class="table-responsive">

                                            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                                                CellPadding="3" DataSourceID="SqlDataSource1"
                                                EmptyDataText="There are no data records to display." OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" EnableModelValidation="True"  CssClass="table table-bordered">
                                                <AlternatingRowStyle CssClass="abc" HorizontalAlign="Left" />
                                                <Columns>

                                                    <asp:BoundField DataField="RequestId" HeaderText="Id"
                                                        SortExpression="RequestId"  HeaderStyle-CssClass="table-primary"/>
                                                    <asp:BoundField DataField="Filename" HeaderText="Filename" HeaderStyle-HorizontalAlign="Center"
                                                        SortExpression="Filename" HeaderStyle-CssClass="table-primary">
                                                        <HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                                                    </asp:BoundField>
                                                    <asp:BoundField DataField="UploadedBy" HeaderText="Uploaded By"
                                                        SortExpression="UploadedBy"  HeaderStyle-CssClass="table-primary"/>
                                                    <asp:BoundField DataField="RequestedBy" HeaderText="Requested By"
                                                        SortExpression="RequestedDateBy"  HeaderStyle-CssClass="table-primary"/>
                                                    <asp:ButtonField ButtonType="Button" CommandName="Approve" HeaderText="Grant" ShowHeader="True" Text="Grant"  HeaderStyle-CssClass="table-primary" ControlStyle-CssClass="btn btn-sm btn-primary shadow-none">
                                                        <ControlStyle></ControlStyle>
                                                    </asp:ButtonField>
                                                    <asp:ButtonField ButtonType="Button" CommandName="Revoke" HeaderText="Revoke" ShowHeader="True" Text="Revoke"  HeaderStyle-CssClass="table-primary" ControlStyle-CssClass="btn btn-sm btn-warning shadow-none">
                                                        <ControlStyle></ControlStyle>
                                                    </asp:ButtonField>
                                                    <asp:ButtonField ButtonType="Button" CommandName="Reject" HeaderText="Reject" ShowHeader="True" Text="Reject"  HeaderStyle-CssClass="table-primary" ControlStyle-CssClass="btn btn-sm btn-danger shadow-none">

                                                        <ControlStyle></ControlStyle>
                                                    </asp:ButtonField>

                                                </Columns>
                                                <FooterStyle BackColor="White" ForeColor="#000066" />
                                                <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                                                <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                                                <RowStyle ForeColor="#000066" />
                                                <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />

                                            </asp:GridView>


                                            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                                ConnectionString="<%$ ConnectionStrings:SecureDbConnectionString %>" SelectCommand=""></asp:SqlDataSource>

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
