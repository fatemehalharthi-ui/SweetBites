using System;
using System.Collections;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Xml.Linq;

public partial class Invoice : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // 1. Retrieve data (Assuming data is stored in Session from the previous order page)
            if (Session["CustomerName"] != null)
            {
                lblCustomerName.Text = Session["CustomerName"].ToString();
                lblProduct.Text = Session["ProductName"] != null ? Session["ProductName"].ToString() : "Sweet Treats";
                lblUnitPrice.Text = Session["Price"] != null ? Session["Price"].ToString() : "0.000";
                lblQuantity.Text = Session["Qty"] != null ? Session["Qty"].ToString() : "1";
                lblTotal.Text = Session["TotalAmount"] != null ? Session["TotalAmount"].ToString() : "0.000";

                // Update the logout message to be personalized
                lblMessage.Text = "Thank you, " + lblCustomerName.Text + ". You have been successfully logged out.";
            }
            else
            {
                // If no session data exists (e.g., direct access to the page)
                lblCustomerName.Text = "Guest";
                lblProduct.Text = "N/A";
                lblTotal.Text = "0.000";
                lblMessage.Text = "You have been logged out.";
            }

            // 2. Perform Logout programmatically
            // We display the data first, then terminate the session for security
            Session.Abandon();
            FormsAuthentication.SignOut();
        }
    }
}