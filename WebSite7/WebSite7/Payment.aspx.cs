using System;
using System.Collections.Generic;

public partial class Payment : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        var cakes = Session["SelectedCakes"] as List<string>;
        var total = Session["TotalPrice"];

        // ❌ No order found
        if (cakes == null || cakes.Count == 0)
        {
            lblStatus.Text = "❌ Error: No order found. Please select cakes first.";
            lblStatus.ForeColor = System.Drawing.Color.Red;

            btnPay.Enabled = false;
            return;
        }

        if (!IsPostBack)
        {
            lblOrderSummary.Text = string.Join("<br/>", cakes);
            lblTotal.Text = total + " OMR";
        }
    }

    protected void btnPay_Click(object sender, EventArgs e)
    {
        // ❌ Validation (payment fields)
        if (string.IsNullOrEmpty(txtName.Text) ||
            string.IsNullOrEmpty(txtCard.Text) ||
            string.IsNullOrEmpty(txtExpiry.Text) ||
            string.IsNullOrEmpty(txtCVV.Text))
        {
            lblStatus.Text = "❌ Please fill all payment details.";
            lblStatus.ForeColor = System.Drawing.Color.Red;
            return;
        }

        // ✅ Save required data for the Invoice before clearing or redirecting
        // We use Session to pass data to the Invoice page
        Session["CustomerName"] = txtName.Text;
        Session["ProductName"] = lblOrderSummary.Text;
        Session["TotalAmount"] = Session["TotalPrice"];

        // Optional: If you have specific unit price/qty, you can set them here
        Session["Price"] = Session["TotalPrice"]; // Example
        Session["Qty"] = "1"; // Example

        // ✅ Success message
        lblStatus.ForeColor = System.Drawing.Color.Green;
        lblStatus.Text = "✅ Payment successful! Redirecting to your invoice...";

        // Redirect to the merged Invoice page
        Response.Redirect("Invoice.aspx");
    }
}