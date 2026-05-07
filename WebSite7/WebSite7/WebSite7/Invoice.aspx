<%@ Page Title="Order Invoice - SweetBites" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Invoice.aspx.cs" Inherits="Invoice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* Main invoice container styling */
        .invoice-container {
            max-width: 650px;
            margin: 40px auto;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.05);
            font-family: 'Times New Roman', Times, serif;
        }

        /* Header section with dashed separator */
        .invoice-header {
            text-align: center;
            border-bottom: 2px dashed #d4a373;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        .invoice-header h2 { color: #d4a373; margin: 0; font-size: 28px; }
        .invoice-header p { color: #888; font-size: 14px; margin-top: 5px; }

        /* Row styling for each data field */
        .invoice-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 18px;
            padding: 8px 0;
            border-bottom: 1px solid #fdf2e9;
        }
        .label { font-weight: bold; color: #5d4037; font-size: 16px; }
        .value { color: #333; font-size: 16px; }

        /* Total amount section highlighting */
        .total-section {
            margin-top: 30px;
            padding: 20px;
            background-color: #fdf2e9;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            font-size: 22px;
            font-weight: bold;
            color: #d4a373;
            border: 1px solid #d4a373;
        }

        /* Button styling for printing or proceeding */
        .btn-print {
            width: 100%;
            height: 50px;
            background: #d4a373;
            color: white;
            border: none;
            border-radius: 8px;
            margin-top: 30px;
            cursor: pointer;
            font-weight: bold;
            font-size: 16px;
            transition: background 0.3s;
        }
        .btn-print:hover { background: #c29262; }

        /* Hide button when printing */
        @media print {
            .btn-print { display: none; }
            .invoice-container { box-shadow: none; border: none; margin: 0; width: 100%; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="invoice-container">
        <div class="invoice-header">
            <h2>Order Invoice</h2>
            <p>Thank you for choosing SweetBites Bakery!</p>
        </div>

        <div class="invoice-row">
            <span class="label">Customer Name:</span>
            <span class="value"><asp:Label ID="lblCustomerName" runat="server"></asp:Label></span>
        </div>

        <div class="invoice-row">
            <span class="label">Product Ordered:</span>
            <span class="value"><asp:Label ID="lblProduct" runat="server"></asp:Label></span>
        </div>

        <div class="invoice-row">
            <span class="label">Unit Price:</span>
            <span class="value"><asp:Label ID="lblUnitPrice" runat="server"></asp:Label> OMR</span>
        </div>

        <div class="invoice-row">
            <span class="label">Quantity:</span>
            <span class="value"><asp:Label ID="lblQuantity" runat="server"></asp:Label></span>
        </div>

        <div class="total-section">
            <span>Total Amount:</span>
            <span><asp:Label ID="lblTotal" runat="server"></asp:Label> OMR</span>
        </div>

        <asp:Button ID="btnPrint" runat="server" Text="Print Your Invoice" CssClass="btn-print" OnClientClick="window.print(); return false;" />
    </div>
</asp:Content>