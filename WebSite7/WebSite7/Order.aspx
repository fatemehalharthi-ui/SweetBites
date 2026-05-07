<%@ Page Title="Order Cake" Language="C#" MasterPageFile="~/Site.Master"
AutoEventWireup="true" CodeFile="Order.aspx.cs" Inherits="Order" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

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

    .cake-card {
        display: flex;
        align-items: center;
        background: #fff;
        border: 1px solid #f0f0f0;
        border-radius: 12px;
        margin-bottom: 15px;
        padding: 12px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.03);
    }

    .cake-card img {
        width: 100px;
        height: 100px;
        border-radius: 8px;
        object-fit: cover;
        margin: 0 15px;
    }

    .cake-info h4 {
        margin: 0;
        color: #d4a373;
    }

    .price-tag {
        font-weight: bold;
        color: #444;
        display: block;
        margin-top: 5px;
    }

    .qty-box {
        width: 60px;
        padding: 5px;
        margin-top: 5px;
    }

    .btn-payment {
        width: 100%;
        height: 50px;
        border: none;
        border-radius: 8px;
        background: #d4a373;
        color: white;
        font-weight: bold;
        font-size: 16px;
        margin-top: 20px;
        cursor: pointer;
    }

    .btn-payment:hover {
        background: #c29262;
    }
</style>

<div class="order-container">

    <!-- Breadcrumb -->
    <div class="breadcrumb-nav">
        <asp:SiteMapPath ID="SiteMapPath1" runat="server" PathSeparator=" / ">
            <CurrentNodeStyle ForeColor="#d4a373" Font-Bold="true" />
            <NodeStyle ForeColor="#888" />
        </asp:SiteMapPath>
    </div>

    <h2 class="title">🧁 Customize Your Order</h2>

    <!-- Chocolate -->
    <div class="cake-card">
        <asp:CheckBox ID="cbChocolate" runat="server" />
        <img src="images/chocolate.jpg" />

        <div class="cake-info">
            <h4>Chocolate Dream</h4>
            <span class="price-tag">10 RO</span>

            <label>Qty:</label>
            <asp:TextBox ID="qtyChocolate" runat="server" Text="0" CssClass="qty-box" />
        </div>
    </div>

    <!-- Vanilla -->
    <div class="cake-card">
        <asp:CheckBox ID="cbVanilla" runat="server" />
        <img src="images/vanilla.jpg" />

        <div class="cake-info">
            <h4>Classic Vanilla</h4>
            <span class="price-tag">8 RO</span>

            <label>Qty:</label>
            <asp:TextBox ID="qtyVanilla" runat="server" Text="0" CssClass="qty-box" />
        </div>
    </div>

    <!-- Red Velvet -->
    <div class="cake-card">
        <asp:CheckBox ID="cbRedVelvet" runat="server" />
        <img src="images/redvelvet.jpg" />

        <div class="cake-info">
            <h4>Royal Red Velvet</h4>
            <span class="price-tag">12 RO</span>

            <label>Qty:</label>
            <asp:TextBox ID="qtyRedVelvet" runat="server" Text="0" CssClass="qty-box" />
        </div>
    </div>

    <!-- Button -->
    <asp:Button ID="btnGoToPayment" runat="server"
        Text="Proceed to Payment 💳"
        CssClass="btn-payment"
        OnClick="btnGoToPayment_Click" />

    <!-- Error Message -->
    <div style="text-align:center; margin-top:15px;">
        <asp:Label ID="lblStatus" runat="server" ForeColor="Red" Font-Size="13px" />
    </div>

</div>

</asp:Content>