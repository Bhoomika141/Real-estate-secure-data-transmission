
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml;
using System.Net.Mail;


namespace SecureDataStorageDeployed
{
    public partial class SendFrd : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            uploadedby.Value = Session["Username"].ToString();
            Random r = new Random();
            int a = r.Next(1234, 999999);
            docid.Value = "DOC" + a.ToString();
            uploadeddate.Value = DateTime.Now.ToString("dd/MM/yyyy");
        }

        protected void upload_ServerClick(object sender, EventArgs e)
        {
            string a = docname.Value;
            string b = docid.Value;
            string c = uploadedby.Value;
            string d = uploadeddate.Value;
            string ee = author.Value;
            string f = Femail.Value;
          



            TextBox txtName = (TextBox)FileUpload1.FindControl("txtName");

            if (FileUpload1.HasFile)
            {
                string fileName = FileUpload1.FileName;
                string exten = Path.GetExtension(fileName);
                //here we have to restrict file type            
                exten = exten.ToLower();
                string[] acceptedFileTypes = new string[7];
                acceptedFileTypes[0] = ".png";
                acceptedFileTypes[1] = ".jpg";
                acceptedFileTypes[2] = ".jpeg";
                acceptedFileTypes[3] = ".pdf";
                acceptedFileTypes[4] = ".doc";
                acceptedFileTypes[5] = ".word";
                acceptedFileTypes[6] = ".pdf";
                bool acceptFile = false;


                for (int i = 0; i <= 6; i++)
                {
                    if (exten == acceptedFileTypes[i])
                    {
                        acceptFile = true;
                    }
                }
                if (!acceptFile)
                {
                    //slabel.Text = "The file you are trying to upload is not a permitted file type!";
                    Response.Write("<script>alert('The file you are trying to upload is not a permitted file type!')</script>");
                }
                else
                {

                    SqlConnection Con = new SqlConnection(ConfigurationManager.AppSettings["Constr"]);
                    try
                    {
                        FileUpload1.SaveAs(Server.MapPath("~/image/") + FileUpload1.FileName);


                        Con.Open();
                        //  GeoCode(txtadd.Value);









                        string query = "insert into FrdDoc(DocName , Docid , UploadedBy , UploadedDate , Doc,DocAuthor ,Femailr) values (@a,@b,@c,@d,@FileUpload1,@ee,@f)";
                        SqlCommand cmd = new SqlCommand(query, Con);





                        //  cmd.Parameters.AddWithValue("@name", txtName.Text);
                        cmd.Parameters.AddWithValue("@a", a);
                        cmd.Parameters.AddWithValue("@b", b);


                        cmd.Parameters.AddWithValue("@c", c);
                        cmd.Parameters.AddWithValue("@d", d);
                   
 


                        cmd.Parameters.AddWithValue("@FileUpload1", "image/" + fileName);

                        cmd.Parameters.AddWithValue("@ee", ee);

                        cmd.Parameters.AddWithValue("@f", f);


                        //    string str = lfile.FileName;
                        //    lfile.SaveAs(Server.MapPath("~/image/") + lfile.FileName);
                        ////    lfile.PostedFile.SaveAs(Server.MapPath("~/Upload/" + str));
                        //    string Image = "~/image/" + str.ToString();
                        //  //  string name = TextBox1.Text;

                        //    SqlCommand cmd = new SqlCommand("insert into UploadDoc values(@email,@name,@Image)", con);
                        //    cmd.Parameters.AddWithValue("@empid", empid);
                        //    cmd.Parameters.AddWithValue("@ename", ename);
                        //    cmd.Parameters.AddWithValue("@photo", "image/" + fileName);
                        //   // cmd.Parameters.AddWithValue("Image", Image);
                        //    con.Open();
                        cmd.ExecuteNonQuery();
                        try
                        {
                            MailMessage m = new MailMessage("skey80754@gmail.com", f, "Welcome Mail !!!", "​Welcome to the Secure Data Sharing application !!!\n Your Friend : " + c + "\n Shared  File  Chech Your Home");
                            SmtpClient s = new SmtpClient("smtp.gmail.com", 587);
                            s.Credentials = new System.Net.NetworkCredential("skey80754@gmail.com", "yummy@123");
                            s.EnableSsl = true;
                            s.Send(m);
                        }
                        catch
                        {
                        }
                        Con.Close();
                        Response.Write("<script>alert('Uploaded Successfully...!')</script>");
                        Response.Write("<script>window.location='SendFrd.aspx'</script>");
                    }
                    catch (Exception ex) { }
                    finally
                    {
                        Con.Close();
                    }
                }
            }
        }
    }
}
            
    
