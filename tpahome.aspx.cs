using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorage
{
    public partial class tpahome : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["Username"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                //uploadedby = "Sunil";
                //SqlDataSource1.SelectCommand=  "SELECT D.DocId,D.DocName,D.UploadedBy,D.UploadedDate,D.Filename,D.Filepath,D.DocAuthor from Docdata D INNER JOIN Request ON D.DocId!=Request.RequestId";
                SqlDataSource1.SelectCommand = "SELECT * FROM Docdata where Published='No'";
            }
        }

        protected void Upload(object sender, EventArgs e)
        {
            //Random r = new Random();
            //int publickey = r.Next(1234, 999999);
            //string s = DateTime.Now.ToString("dd");
            //Random r1 = new Random(Convert.ToInt32(s));
            //int aggregatekey = r1.Next(123, 999999);
            // string path = Server.MapPath(@".\upload\") + (FileUpload1.PostedFile.FileName);
            // FileUpload1.SaveAs(Server.MapPath(@".\upload\") + (FileUpload1.PostedFile.FileName));
            // SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
            // try
            // {
            //     con.Open();
            //     string query = "insert into Docdata values('" + docname.Value + "','" + docid.Value + "','" + uploadedby.Value + "','" + uploadeddate.Value + "','" + FileUpload1.FileName + "','" + path + "','" + author.Value + "','" + publickey.ToString() + "','" + aggregatekey.ToString() + "');";
            //     SqlCommand cmd = new SqlCommand(query, con);
            //     cmd.ExecuteNonQuery();
            // }
            // catch
            // {
            // }
            // finally
            // {
            //     con.Close();
            // }
        }

        protected void Reset(object sender, EventArgs e)
        {

        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {

            if (e.CommandName == "Delete")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Delete from Docdata where DocId='" + row.Cells[1].Text + "'";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();

                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("tpahome.aspx");
                }
            }
            if (e.CommandName == "Approve")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Update Request set Published='Yes' where RequestId='" + row.Cells[0].Text + "';";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();
                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("tpahome.aspx");
                }
            }

            if (e.CommandName == "Download")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                try
                {

                    string strURL = string.Empty;
                    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                    try
                    {
                        con.Open();
                        string query = "select Filepath from Docdata where DocId='" + row.Cells[1].Text + "'";
                        SqlCommand cmd = new SqlCommand(query, con);
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.HasRows)
                        {
                            while (dr.Read())
                            {
                                strURL = dr["Filepath"].ToString();

                                WebClient req = new WebClient();
                                HttpResponse response = HttpContext.Current.Response;
                                response.Clear();
                                response.ClearContent();
                                response.ClearHeaders();
                                response.Buffer = true;
                                Response.AddHeader("Content-Disposition", "attachment;filename=\"" + strURL + "\"");
                                Response.TransmitFile(strURL);
                                Response.End();
                            }
                        }
                    }
                    catch
                    {
                    }
                    finally
                    {
                        con.Close();
                    }
                }
                catch (Exception ex)
                {
                }
            }
        }

        protected void RowDelete(Object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception == null)
            {
                GridView1.EmptyDataText = "Row deleted successfully.";
            }

        }



    }
}