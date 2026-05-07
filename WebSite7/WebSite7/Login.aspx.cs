using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string connString = ConfigurationManager.ConnectionStrings["MyBakeryDB"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connString))
        {
            string sqlQuery = "SELECT COUNT(*) FROM Users WHERE Username = @user AND Password = @pass";
            SqlCommand cmd = new SqlCommand(sqlQuery, conn);

            cmd.Parameters.AddWithValue("@user", txtUser.Text);
            cmd.Parameters.AddWithValue("@pass", txtPass.Text);

            try
            {
                conn.Open();
                int userCount = (int)cmd.ExecuteScalar();

                if (userCount > 0)
                {
                    Session["UserName"] = txtUser.Text;
                    Response.Redirect("Home.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Invalid Username or Password');</script>");
                }
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Database Error: " + ex.Message + "');</script>");
            }
        }
    }
}