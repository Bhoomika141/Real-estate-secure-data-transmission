
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorageDeployed
{
    public partial class FrdDownload : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string email = Session["email"] as string;

            SqlDataSource1.SelectCommand = "SELECT * FROM FrdDoc where Femailr='" + email + "'";
        }
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
         
            
            {

                if (e.CommandName == "Download")
                {
                    try
                    {
                        int x = Convert.ToInt32(e.CommandArgument);
                        GridViewRow row = GridView1.Rows[x];
                        string strURL = string.Empty;
                        SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                        try
                        {
                            con.Open();
                            string query = "select Doc from FrdDoc where Docid='" + row.Cells[0].Text + "';";
                            SqlCommand cmd = new SqlCommand(query, con);
                            SqlDataReader dr = cmd.ExecuteReader();

                            if (dr.HasRows)
                            {
                                while (dr.Read())
                                {
                                    strURL = dr["Doc"].ToString();

                                    WebClient req = new WebClient();
                                    HttpResponse response = HttpContext.Current.Response;
                                    response.Clear();
                                    response.ClearContent();
                                    response.ClearHeaders();
                                    response.Buffer = true;
                                    Response.AddHeader("Content-Disposition", "attachment;filename=\"" + strURL + "\"");
                                    Response.TransmitFile(strURL);
                                    // HttpContext.Current.ApplicationInstance.CompleteRequest();
                                    // Response.End();
                                }
                            }
                            dr.Close();


                        }

                        catch (Exception ex)
                        {
                        }

                        finally
                        {
                            con.Close();
                        }

                    }
                    catch
                    {
                    }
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

        protected void OnPageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            GridView1.PageIndex = e.NewPageIndex;
            GridView1.DataBind();
        }
    }

}
    