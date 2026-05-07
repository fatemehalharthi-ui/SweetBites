<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div style="display: flex; align-items: center; justify-content: space-between; gap: 40px; padding: 20px;">
        
        <div style="flex: 1;">
            <h1 style="font-size: 52px; line-height: 1.1; color: #333; margin: 0;">
                Baked with <span style="color: #d4a373;">Love</span>,<br />
                Delivered to <span style="color: #d4a373;">You</span>.
            </h1>
            <p style="font-size: 18px; color: #777; margin: 25px 0 40px; line-height: 1.6;">
                Experience the finest selection of premium cakes in town. 
                Whether it's a birthday, wedding, or a simple treat, we make every moment special.
            </p>
            
            <asp:Button ID="btnShopNow" runat="server" Text="Order Your Cake Now 🍰" 
    PostBackUrl="~/Order.aspx" 
    CausesValidation="false" 
    style="background:#d4a373; color:white; padding:18px 45px; border:none; border-radius:8px; 
    font-size:18px; font-weight:bold; cursor:pointer; transition: 0.3s; box-shadow: 0 10px 20px rgba(212,163,115,0.3);" />

            <div style="margin-top: 25px;">
                <span style="font-size: 14px; color: #bbb;">⭐ Trusted by 1000+ Happy Customers</span>
            </div>
        </div>
        
        <div style="flex: 1; text-align: right; position: relative;">
            <img src="https://images.unsplash.com/photo-1565958011703-44f9829ba187?q=80&w=700" 
                 alt="Delicious Cake" 
                 style="width: 100%; max-width: 480px; border-radius: 50px 150px 50px 50px; 
                 box-shadow: 25px 25px 0px #faedcd; border: 5px solid white;" />
            
            <div style="position: absolute; bottom: 20px; right: -20px; background: white; padding: 15px; border-radius: 15px; box-shadow: 0 10px 20px rgba(0,0,0,0.1); text-align: center;">
                <span style="display: block; font-size: 20px; font-weight: bold; color: #d4a373;">100%</span>
                <span style="font-size: 12px; color: #777;">Freshly Baked</span>
            </div>
        </div>
    </div>

    <div style="margin-top: 80px; display: grid; grid-template-columns: repeat(3, 1fr); gap: 30px; text-align: center;">
        <div style="padding: 20px; background: #fff; border-radius: 15px; border: 1px solid #f0f0f0;">
            <h3 style="color: #d4a373;">Fast Delivery</h3>
            <p style="font-size: 14px; color: #888;">Order and get it delivered in under 2 hours.</p>
        </div>
        <div style="padding: 20px; background: #fff; border-radius: 15px; border: 1px solid #f0f0f0;">
            <h3 style="color: #d4a373;">Custom Orders</h3>
            <p style="font-size: 14px; color: #888;">Customize your cake with your own message and style.</p>
        </div>
        <div style="padding: 20px; background: #fff; border-radius: 15px; border: 1px solid #f0f0f0;">
            <h3 style="color: #d4a373;">Secure Payment</h3>
            <p style="font-size: 14px; color: #888;">Safe and fast online transactions for your peace of mind.</p>
        </div>
    </div>
</asp:Content>