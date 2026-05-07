<%@ Page Title="Payment" Language="C#" MasterPageFile="~/Site.Master"
    AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .order-container {
        max-width: 800px;
        margin: 20px auto;
        background: white;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 5px 25px rgba(0,0,0,0.05);
    }

    .title {
        color: #d4a373;
        font-weight: 600;
        margin-bottom: 25px;
        border-bottom: 2px solid #fdf2e9;
        padding-bottom: 10px;
    }

    .breadcrumb-nav {
        font-size: 13px;
        margin-bottom: 20px;
        color: #888;
    }

    .summary-box {
        background: #fafafa;
        padding: 15px;
        border-radius: 12px;
        border: 1px solid #eee;
        margin-bottom: 20px;
        font-size: 14px;
    }

    .input {
        width: 100%;
        padding: 10px;
        margin: 8px 0;
        border: 1px solid #ddd;
        border-radius: 6px;
    }

    .btn-payment {
        width: 100%;
        height: 50px;
        border: none;
        border-radius: 8px;
        background: #d4a373;
        color: white;
        font-weight: bold;
        cursor: pointer;
        margin-top: 20px;
        font-size: 16px;
    }

    .btn-payment:hover {
        background: #c29262;
    }
</style>

<div class="order-container">

    <div class="breadcrumb-nav">
        <asp:SiteMapPath ID="SiteMapPath1" runat="server" PathSeparator=" / ">
            <CurrentNodeStyle ForeColor="#d4a373" Font-Bold="true" />
            <NodeStyle ForeColor="#888" />
        </asp:SiteMapPath>
    </div>

    <h2 class="title">💳 Payment</h2>

    <asp:Label ID="lblStatus" runat="server" ForeColor="Red" Font-Size="13px" />

    <br /><br />

    <div class="summary-box">
        <b>Your Order:</b><br />
        <asp:Label ID="lblOrderSummary" runat="server" />
        <br /><br />
        <b>Total Amount:</b>
        <asp:Label ID="lblTotal" runat="server" ForeColor="#d4a373" />
    </div>

    <asp:TextBox ID="txtName" runat="server" CssClass="input" placeholder="Card Holder Name" />
    <asp:TextBox ID="txtCard" runat="server" CssClass="input" placeholder="Card Number" MaxLength="16" />
    <asp:TextBox ID="txtExpiry" runat="server" CssClass="input" placeholder="MM/YY" MaxLength="5" />
    <asp:TextBox ID="txtCVV" runat="server" CssClass="input" placeholder="CVV" MaxLength="3" />

    <asp:Button ID="btnPay" runat="server" Text="Complete Payment & Get Invoice 💳"
        CssClass="btn-payment" OnClick="btnPay_Click" />

</div>

</asp:Content>