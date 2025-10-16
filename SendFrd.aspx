<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SendFrd.aspx.cs" Inherits="SecureDataStorageDeployed.SendFrd" %>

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


    <div style="min-height:400px;background-color:#00001a;color:white;padding-top:50px;">
            <div style="width:30%;float:left;margin:0;">.
            </div>


            <div style="width:50%;float:left;padding-left:1px;">
              <form id="form1" runat="server">
            
              <table class="container" style="color:#ffffcc;padding-top:150px;">
              <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Document Name :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<input type="text" id="docname" runat="server" style="border-radius:10px;height:25px;" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Document Id :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<input type="text" id="docid"  runat="server" style="border-radius:10px;height:25px;" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                   <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Uploaded By :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<input type="text" id="uploadedby"  runat="server" style="border-radius:10px;height:25px;" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                   <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Uploaded Date :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<input type="text" id="uploadeddate"  runat="server" style="border-radius:10px;height:25px;" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Upload Document :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<asp:FileUpload ID="FileUpload1" style="border-radius:10px;height:25px;"
                              runat="server" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                   <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right"> Author of Document :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<input type="text" id="author" runat="server" style="border-radius:10px;height:25px;" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>

                    <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right"> Send To :
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;<input type="text" id="Femail" runat="server" style="border-radius:10px;height:25px;" /></td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                          <input type="button" id="reset" value="Reset"  runat="server" class="link1" style="width:90px;border-radius:10px;height:25px;padding-right:10px;" /></td>
                      <td align="left">
                          &nbsp;&nbsp;&nbsp;&nbsp;
                          <input id="upload" type="button" value="Upload" onserverclick="upload_ServerClick" runat="server" class="link1" style="width:90px;border-radius:10px;height:25px;" /></td>
                      <td align="center">
                          &nbsp;</td>
                      <td align="left">&nbsp;&nbsp;</td>
                  </tr>
                 
              </table>
            </form>
            </div>

            <div style="width:30%;float:right;">
            </div>
        </div>
	
	
	
	<footer style="text-align:center;color:black;">
		<div class="wrapper">
			<div class="rights">
				
				<p>© Cloud Mapper. All Rights Reserved <script>document.write(new Date().getFullYear());</script>  </p>
			</div>

		</div>		
	</footer><!--  End footer  -->
    <script src='../ga.js'></script>
</body>
</html>