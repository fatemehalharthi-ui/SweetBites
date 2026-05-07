<%@ Page Title="Order Cake" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Order.aspx.cs" Inherits="Order" %>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

<style>
    /* Main container styling for a compact, professional look */
    .order-container {
        max-width: 800px;
        margin: 20px auto;
        background: white;
        padding: 35px;
        border-radius: 15px;
        box-shadow: 0 5px 25px rgba(0,0,0,0.05);
    }

    /* Page title styling */
    .title { 
        color: #d4a373; 
        font-weight: 600; 
        margin-bottom: 25px; 
        border-bottom: 2px solid #fdf2e9; 
        padding-bottom: 10px; 
    }

    /* SiteMapPath styling to match the Omani theme */
    .breadcrumb-nav { font-size: 13px; margin-bottom: 20px; color: #888; }

    /* Custom styling for the CheckBoxList items */
    .cake-list-container { list-style: none; padding: 0; margin: 0; }
    
    .cake-card { 
        display: flex; 
        align-items: center; 
        background: #fff; 
        border: 1px solid #f0f0f0; 
        border-radius: 12px; 
        margin-bottom: 15px; 
        padding: 12px;
        transition: transform 0.2s, border-color 0.2s;
        cursor: pointer;
    }

    .cake-card:hover { 
        border-color: #d4a373; 
        transform: translateY(-2px);
        box-shadow: 0 4px 12px rgba(0,0,0,0.05);
    }

    /* Image styling within the cards */
    .cake-card img { 
        width: 100px; 
        height: 100px; 
        border-radius: 8px; 
        object-fit: cover; 
        margin-right: 20px; 
    }
    
    /* Product information styling */
    .cake-info h4 { margin: 0; color: #d4a373; font-size: 17px; }
    .cake-info p { font-size: 12px; color: #777; margin: 4px 0; line-height: 1.4; }
    .price-tag { font-weight: bold; color: #444; font-size: 14px; display: block; margin-top: 5px; }

    /* The "Proceed to Payment" button styling */
    .btn-payment {
        width: 100%; 
        height: 50px; 
        border: none; 
        border-radius: 8px;
        background: #d4a373;
        color: white; 
        font-weight: bold; 
        cursor: pointer; 
        margin-top: 25px; 
        font-size: 16px;
        transition: background 0.3s;
    }
    .btn-payment:hover { background: #c29262; }
</style>

<div class="order-container">
    
    <div class="breadcrumb-nav">
        <asp:SiteMapPath ID="SiteMapPath1" runat="server" PathSeparator=" / ">
            <CurrentNodeStyle ForeColor="#d4a373" Font-Bold="true" />
            <NodeStyle ForeColor="#888" />
        </asp:SiteMapPath>
    </div>

    <h2 class="title">🍰 Customize Your Order</h2>

    <div style="margin-bottom: 25px;">
        <label style="font-size:14px; color:#555; display:block; margin-bottom:5px;">Select Pick-up Date:</label>
        <asp:TextBox ID="txtDate" runat="server" TextMode="Date" style="width:100%; padding:10px; border:1px solid #ddd; border-radius:5px;"></asp:TextBox>
    </div>

    <label style="font-size:14px; color:#555; display:block; margin-bottom:10px;">Choose one or more delicious cakes:</label>
    <asp:CheckBoxList ID="cblCakes" runat="server" CssClass="cake-list-container" RepeatLayout="UnorderedList">
        <asp:ListItem Value="Chocolate">
            <div class="cake-card">
                <img src="images/chocolate.jpg" alt="Chocolate" />
                <div class="cake-info">
                    <h4>Chocolate Dream</h4>
                    <p>Premium dark chocolate layers with silky ganache.</p>
                    <span class="price-tag">Price: 10 RO</span>
                </div>
            </div>
        </asp:ListItem>

        <asp:ListItem Value="Vanilla">
            <div class="cake-card">
                <img src="images/vanilla.jpg" alt="Vanilla" />
                <div class="cake-info">
                    <h4>Classic Vanilla</h4>
                    <p>Light sponge cake with organic Omani honey and vanilla.</p>
                    <span class="price-tag">Price: 8 RO</span>
                </div>
            </div>
        </asp:ListItem>

        <asp:ListItem Value="RedVelvet">
            <div class="cake-card">
                <img src="images/redvelvet.jpg" alt="Red Velvet" />
                <div class="cake-info">
                    <h4>Royal Red Velvet</h4>
                    <p>Silky smooth texture with luxury cream cheese frosting.</p>
                    <span class="price-tag">Price: 12 RO</span>
                </div>
            </div>
        </asp:ListItem>
    </asp:CheckBoxList>

    <asp:Button ID="btnGoToPayment" runat="server" Text="Proceed to Payment 💳" 
        OnClick="btnGoToPayment_Click" CssClass="btn-payment" />

    <div style="text-align:center; margin-top:15px;">
        <asp:Label ID="lblStatus" runat="server" ForeColor="Red" Font-Size="13px"></asp:Label>
    </div>
</div>

</asp:Content>