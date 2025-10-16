using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorage
{
    public partial class managefiles : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                DataTable dt = new DataTable();
                dt.Columns.AddRange(new DataColumn[4] { new DataColumn("DocId", typeof(string)),
                            new DataColumn("DocName", typeof(string)),
                            new DataColumn("Filename", typeof(string)),
                            new DataColumn("DocAuthor", typeof(string))});
                string constr = ConfigurationManager.AppSettings["ConStr"];
                using (SqlConnection con = new SqlConnection(constr))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Docdata"))
                    {
                        cmd.Connection = con;
                        con.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.HasRows)
                        {
                            while (dr.Read())
                            {
                                dt.Rows.Add(dr.GetValue(1).ToString(), dr.GetValue(0).ToString(), dr.GetValue(4).ToString(), dr.GetValue(6).ToString());
                            }
                        }
                        con.Close();
                    }

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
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
                    Response.Redirect("managefiles.aspx");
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