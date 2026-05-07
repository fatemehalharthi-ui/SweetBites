using System;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Order : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Initial page logic can be placed here if needed
    }

    /// <summary>
    /// Event handler for the Payment button click.
    /// It validates selection and redirects the user.
    /// </summary>
    protected void btnGoToPayment_Click(object sender, EventArgs e)
    {
        // Flag to check if any cake was selected
        bool isSelectionMade = false;

        // Iterate through all items in the CheckBoxList
        foreach (ListItem item in cblCakes.Items)
        {
            if (item.Selected)
            {
                isSelectionMade = true;
                break; // Exit loop as soon as one selection is found
            }
        }

        if (isSelectionMade)
        {
            // Successful validation: Redirect to the Payment page
            Response.Redirect("Payment.aspx");
        }
        else
        {
            // Fail validation: Prompt the user to select at least one item
            lblStatus.Text = "Attention: Please select at least one cake to proceed to payment.";
        }
    }
}