<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .order-container {
            max-width: 500px;
            margin: 40px auto;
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
            text-align: center;
        }

        .breadcrumb-nav {
            font-size: 13px;
            margin-bottom: 20px;
            color: #888;
            text-align: center;
        }

        .cake-card {
            display: flex;
            flex-direction: column;
            background: #fff;
            border: 1px solid #f0f0f0;
            border-radius: 12px;
            margin-bottom: 15px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.03);
        }

        .label-text {
            color: #444;
            font-weight: bold;
            display: block;
            margin-bottom: 8px;
        }

        .qty-box {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            margin-bottom: 5px;
            box-sizing: border-box; /* Ensures padding doesn't affect width */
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
            transition: background 0.3s;
        }

        .btn-payment:hover {
            background: #c29262;
        }

        .error-msg {
            font-size: 12px;
            margin-bottom: 10px;
        }
    </style>

    <div class="order-container">
        <h2 class="title">Login to Sweet Bakery</h2>
        <div class="breadcrumb-nav">Please enter your credentials to access your delicious orders.</div>

        <div class="cake-card">
            <asp:Label ID="lblUser" runat="server" Text="Username:" CssClass="label-text"></asp:Label>
            <asp:TextBox ID="txtUser" runat="server" CssClass="qty-box" placeholder="Enter username"></asp:TextBox>
            <%-- Requirement 5: Validation Control for Username  --%>
            <asp:RequiredFieldValidator ID="rfvUser" runat="server" 
                ControlToValidate="txtUser" 
                ErrorMessage="* Username is required" 
                ForeColor="Red" 
                Display="Dynamic" 
                CssClass="error-msg">
            </asp:RequiredFieldValidator>

            <br />

            <asp:Label ID="lblPass" runat="server" Text="Password:" CssClass="label-text"></asp:Label>
            <asp:TextBox ID="txtPass" runat="server" CssClass="qty-box" TextMode="Password" placeholder="Enter password"></asp:TextBox>
            <%-- Requirement 5: Validation Control for Password  --%>
            <asp:RequiredFieldValidator ID="rfvPass" runat="server" 
                ControlToValidate="txtPass" 
                ErrorMessage="* Password is required" 
                ForeColor="Red" 
                Display="Dynamic" 
                CssClass="error-msg">
            </asp:RequiredFieldValidator>
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Login Now" CssClass="btn-payment" OnClick="btnLogin_Click" />
        
        <div style="text-align: center; margin-top: 15px;">
            <p style="font-size: 13px; color: #888;">New user? <a href="CreateAccount.aspx" style="color: #d4a373;">Create an account</a></p>
        </div>
    </div>
</asp:Content>