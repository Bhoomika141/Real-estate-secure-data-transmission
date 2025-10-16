<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="FrdDownload.aspx.cs" Inherits="SecureDataStorageDeployed.FrdDownload" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
	<meta charset="utf-8">
	<meta name="author" content="pixelhint.com">
	<meta name="description" content="Sublime Stunning free HTML5/CSS3 website template"/>
	<link rel="stylesheet" type="text/css" href="css/reset.css">
	<link rel="stylesheet" type="text/css" href="css/fancybox-thumbs.css">
	<link rel="stylesheet" type="text/css" href="css/fancybox-buttons.css">
	<link rel="stylesheet" type="text/css" href="css/fancybox.css">
	<link rel="stylesheet" type="text/css" href="css/animate.css">
	<link rel="stylesheet" type="text/css" href="css/main.css">

    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/fancybox.js"></script>
    <script type="text/javascript" src="js/fancybox-buttons.js"></script>
    <script type="text/javascript" src="js/fancybox-media.js"></script>
    <script type="text/javascript" src="js/fancybox-thumbs.js"></script>
    <script type="text/javascript" src="js/wow.js"></script>
    <script type="text/javascript" src="js/main.js"></script>

    <style>
body 
   {
    background-color:gold;
}
    </style>
    
</head>
<body>
    <section class="billboard light" style="height:100px;">
		<header class="wrapper light">
			<a href="index.aspx"><img class="logo" src="img/logo.png" alt="" style="width:300px;height:40px;"/></a>
			<nav>
				<ul>
						<li><a href="userpage.aspx">Home</a></li> 
						<li><a href="fileupload.aspx">File Upload</a></li>
						<li><a href="filerequest.aspx">File Request</a></li> 
						<li><a href="managerequest.aspx">Manage Request</a></li>      
						<li><a href="managemyfiles.aspx">Manage My Files</a></li> 
                    	                     
						<li><a href="login.aspx">Logout</a></li>
				</ul>
			</nav>
		</header>

	</section><!--  End billboard  -->
     <!-- PRE LOADER -->
    




     <!-- HOME -->
     <section id="home">
       <form id="form1" runat="server">
				<h3 style="margin-left:10%;margin-top:7%;color:gold;font-size:25px">View File:</h3><br />
              <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataSourceID="SqlDataSource1" 
                    EmptyDataText="There are no data records to display." ForeColor="#333333" 
                    GridLines="None" Width="1000px" OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" Style="color: #f5f5f5;margin-left:15%;margin-top:7%" HeaderStyle-ForeColor="#9fdfbf" AllowPaging="true"
    OnPageIndexChanging="OnPageIndexChanging" PageSize="8">
                    <AlternatingRowStyle BackColor="White" ForeColor="#284775" CssClass="abc" HorizontalAlign="Left" />
                    <Columns>
                     <asp:BoundField DataField="DocId" HeaderText="ID" HeaderStyle-HorizontalAlign="Center"
                            SortExpression="DocId" ItemStyle-HorizontalAlign="Center"/>

                             <asp:BoundField DataField="DocName" HeaderText="Document Name" HeaderStyle-HorizontalAlign="Center"
                            SortExpression="DocId" ItemStyle-HorizontalAlign="Center"/>
                        
                        <asp:BoundField DataField="UploadedBy" HeaderText="Name" HeaderStyle-HorizontalAlign="Center"
                            SortExpression="DocId" ItemStyle-HorizontalAlign="Center"/>
                         <asp:BoundField DataField="Femailr" HeaderText="Email"  HeaderStyle-HorizontalAlign="Center"
                            SortExpression="DocName" ItemStyle-HorizontalAlign="Center"/>

                        <asp:BoundField DataField="Doc" HeaderText="File"  HeaderStyle-HorizontalAlign="Center"
                            SortExpression="DocName" ItemStyle-HorizontalAlign="Center"/>

                         

                         <%--<asp:BoundField DataField="Cdate" HeaderText="Last Date"  HeaderStyle-HorizontalAlign="Center"
                            SortExpression="DocName" ItemStyle-HorizontalAlign="Center"/>

                            <asp:BoundField DataField="Doc" HeaderText=" doc" 
                            SortExpression="UploadedBy" ItemStyle-HorizontalAlign="Center"/>--%>  
                          
 
                                          
                        <asp:ButtonField ButtonType="Button" CommandName="Download" HeaderText="Download" ShowHeader="True" Text="Download" ControlStyle-Width="150px" ControlStyle-CssClass="btn btn-primary btn-md"  ItemStyle-HorizontalAlign="Center"/>
                   
                    </Columns>
                    <EditRowStyle BackColor="#999999" />
                    <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
                    <SortedAscendingCellStyle BackColor="#E9E7E2" />
                    <SortedAscendingHeaderStyle BackColor="#506C8C" />
                    <SortedDescendingCellStyle BackColor="#FFFDF8" />
                    <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
                </asp:GridView>
            
                          
                          <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                              
                  ConnectionString="<%$ ConnectionStrings:SecureDbConnectionString %>" SelectCommand=""></asp:SqlDataSource>
                     
        </asp:Panel>
                </form>
     </section>


     <!-- FEATURE -->
     

     <!-- SCRIPTS -->
     <script src="js/jquery.js"></script>
     <script src="js/bootstrap.min.js"></script>
     <script src="js/owl.carousel.min.js"></script>
     <script src="js/smoothscroll.js"></script>
     <script src="js/custom.js"></script>

</body>
</html>

