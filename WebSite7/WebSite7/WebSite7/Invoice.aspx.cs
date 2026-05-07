using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Invoice : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        // Requirement #10: Use Control Structures (if statement) to handle page logic
        if (!IsPostBack)
        {
            // Requirement #6: Retrieve data from Session State
            // Check if the user is logged in by verifying the Session variable
            if (Session["UserName"] != null)
            {
                // Set the customer name from the session
                lblCustomerName.Text = Session["UserName"].ToString();

                // Retrieve order details stored in Session from the Order page
                // Use ternary operators for clean null checking
                string productName = Session["SelectedCake"] != null ? Session["SelectedCake"].ToString() : "Not Selected";
                double price = Session["Price"] != null ? Convert.ToDouble(Session["Price"]) : 0.0;
                int qty = Session["Qty"] != null ? Convert.ToInt32(Session["Qty"]) : 0;

                // Step 1: Assign values to the web controls
                lblProduct.Text = productName;
                lblUnitPrice.Text = price.ToString("F3"); // F3 formats to 3 decimal places for Omani Rial
                lblQuantity.Text = qty.ToString();

                // Step 2: Requirement #9 - Call a custom Function to perform calculations
                double finalTotal = CalculateTotal(price, qty);

                // Step 3: Display the final result
                lblTotal.Text = finalTotal.ToString("F3");
            }
            else
            {
                // Requirement #10: Control Structure - Redirect to Register if session is missing
                Response.Redirect("CreateAccount.aspx");
            }
        }
    }

    /// <summary>
    /// Requirement #9: This is a custom Function created to perform the mathematical 
    /// calculation for the total order cost.
    /// </summary>
    /// <param name="unitPrice">The price of a single cake/sweet</param>
    /// <param name="quantity">The number of items the customer wants</param>
    /// <returns>Double representing the total price</returns>
    public double CalculateTotal(double unitPrice, int quantity)
    {
        // Simple business logic: Multiply unit price by the quantity ordered
        return unitPrice * quantity;
    }
}