using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class Feedback : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnSubmitFeedback_Click(object sender, EventArgs e)
    {
        string connString = ConfigurationManager.ConnectionStrings["MyBakeryDB"].ConnectionString;

        using (SqlConnection conn = new SqlConnection(connString))
        {
            // Requirement 7: Insert operation in database
            string sqlQuery = "INSERT INTO Feedback (UserEmail, Subject, Comments, DateSubmitted) VALUES (@email, @sub, @msg, @date)";
            SqlCommand cmd = new SqlCommand(sqlQuery, conn);

            cmd.Parameters.AddWithValue("@email", txtEmail.Text);
            cmd.Parameters.AddWithValue("@sub", ddlSubject.SelectedValue);
            cmd.Parameters.AddWithValue("@msg", txtComments.Text);
            cmd.Parameters.AddWithValue("@date", DateTime.Now);

            try
            {
                conn.Open();
                cmd.ExecuteNonQuery();
                Response.Write("<script>alert('Thank you for your feedback!');</script>");

                // Clear fields
                txtEmail.Text = "";
                txtComments.Text = "";
            }
            catch (Exception ex)
            {
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }
    }
}