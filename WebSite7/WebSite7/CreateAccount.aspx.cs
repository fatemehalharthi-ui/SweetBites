using System;
using System.Data.SqlClient;
using System.IO;
using System.Drawing;

public partial class CreateAccount : System.Web.UI.Page
{
    // Connection string to SQL Express
    string connStr = @"Data Source=.\SQLEXPRESS;Initial Catalog=SweetBitesDB;Integrated Security=True";

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (Page.IsValid)
        {
            try
            {
                // 1. Handling File Upload
                string folderPath = Server.MapPath("~/UserIDs/");
                if (!Directory.Exists(folderPath))
                {
                    Directory.CreateDirectory(folderPath);
                }

                string fileName = Path.GetFileName(fuIdentity.FileName);
                string savePath = folderPath + fileName;
                fuIdentity.SaveAs(savePath);

                // 2. Database Operation (Insert User)
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO Users (Username, Email, Password, IDPath) VALUES (@User, @Email, @Pass, @Path)";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@User", txtUsername.Text);
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
                    cmd.Parameters.AddWithValue("@Pass", txtPassword.Text);
                    cmd.Parameters.AddWithValue("@Path", "UserIDs/" + fileName);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    // 3. Session State & Navigation
                    Session["UserName"] = txtUsername.Text;
                    Response.Redirect("Order.aspx"); 
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Registration Error: " + ex.Message;
                lblMessage.ForeColor = Color.Red;
            }
        }
    }
}