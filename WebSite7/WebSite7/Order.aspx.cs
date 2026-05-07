using System;
using System.Collections.Generic;

public partial class Order : System.Web.UI.Page
{
    protected void btnGoToPayment_Click(object sender, EventArgs e)
    {
        List<string> selected = new List<string>();
        int total = 0;

        // Chocolate
        if (cbChocolate.Checked)
        {
            int qty = Convert.ToInt32(qtyChocolate.Text);
            if (qty > 0)
            {
                selected.Add("Chocolate x " + qty);
                total += qty * 10;
            }
        }

        // Vanilla
        if (cbVanilla.Checked)
        {
            int qty = Convert.ToInt32(qtyVanilla.Text);
            if (qty > 0)
            {
                selected.Add("Vanilla x " + qty);
                total += qty * 8;
            }
        }

        // Red Velvet
        if (cbRedVelvet.Checked)
        {
            int qty = Convert.ToInt32(qtyRedVelvet.Text);
            if (qty > 0)
            {
                selected.Add("Red Velvet x " + qty);
                total += qty * 12;
            }
        }

        // ❌ Validation
        if (selected.Count == 0)
        {
            lblStatus.Text = "❌ Please select at least one cake with quantity.";
            return;
        }

        // Save
        Session["SelectedCakes"] = selected;
        Session["TotalPrice"] = total;

        Response.Redirect("Payment.aspx");
    }
}