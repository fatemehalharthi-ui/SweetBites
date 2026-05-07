<%@ Page Title="Order Invoice & Logout - SweetBites" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Invoice.aspx.cs" Inherits="Invoice" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        /* تنسيق حاوية الفاتورة */
        .invoice-container {
            max-width: 650px;
            margin: 40px auto;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.05);
            font-family: 'Times New Roman', Times, serif;
        }

        .invoice-header {
            text-align: center;
            border-bottom: 2px dashed #d4a373;
            padding-bottom: 20px;
            margin-bottom: 30px;
        }
        .invoice-header h2 { color: #d4a373; margin: 0; font-size: 28px; }
        .invoice-header p { color: #888; font-size: 14px; margin-top: 5px; }

        .invoice-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 18px;
            padding: 8px 0;
            border-bottom: 1px solid #fdf2e9;
        }
        .label { font-weight: bold; color: #5d4037; font-size: 16px; }
        .value { color: #333; font-size: 16px; }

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

        /* تنسيق قسم تسجيل الخروج المدمج */
        .logout-section {
            margin-top: 40px;
            padding-top: 30px;
            border-top: 1px solid #eee;
            text-align: center;
        }

        .logout-section h3 { color: #d4a373; margin-bottom: 10px; }
        .msg { color: #777; font-size: 14px; display: block; margin-bottom: 20px; }

        .btn-group { margin-top: 20px; }

        .btn {
            display: inline-block;
            padding: 12px 18px;
            margin: 8px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
            border: none;
            cursor: pointer;
        }

        .btn-print {
            background: #d4a373;
            color: white;
            width: 100%;
            font-size: 16px;
        }

        .btn-home { background: #d4a373; color: white; }
        .btn-feedback { background: #eee; color: #333; }

        .btn:hover { opacity: 0.8; }

        @media print {
            .btn-print, .logout-section { display: none; }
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

        <asp:Button ID="btnPrint" runat="server" Text="Print Your Invoice" CssClass="btn btn-print" OnClientClick="window.print(); return false;" />

        <div class="logout-section">
            <h3>👋 Ready to go?</h3>
            <asp:Label ID="lblMessage" runat="server" CssClass="msg" Text="You have been safely logged out."></asp:Label>
            
            <div class="btn-group">
                <asp:HyperLink ID="lnkHome" runat="server" NavigateUrl="Home.aspx" CssClass="btn btn-home">
                    Go to Home 🏠
                </asp:HyperLink>

                <asp:HyperLink ID="lnkFeedback" runat="server" NavigateUrl="Feedback.aspx" CssClass="btn btn-feedback">
                    Go to Feedback ⭐
                </asp:HyperLink>
            </div>
        </div>
    </div>
</asp:Content>