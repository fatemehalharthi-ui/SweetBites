<%@ Page Title="Create Account - SweetBites" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="CreateAccount.aspx.cs" Inherits="CreateAccount" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style>
        .registration-container {
            max-width: 700px;
            margin: 40px auto;
            background: white;
            padding: 35px;
            border-radius: 15px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.05);
            font-family: 'Times New Roman', Times, serif; 
        }
        .title { 
            color: #d4a373; font-weight: 600; margin-bottom: 25px; 
            border-bottom: 2px solid #fdf2e9; padding-bottom: 10px; text-align: center;
        }
        .form-row {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
            gap: 15px;
        }
        .form-label { flex: 0 0 130px; color: #444; font-weight: bold; font-size: 14px; }
        .field-container { flex: 1; }
        .form-control {
            width: 100%;
            padding: 10px;
            border: 1px solid #f0f0f0;
            border-radius: 8px;
            box-sizing: border-box;
        }
        .form-control:focus { border-color: #d4a373; outline: none; }
        .error-message {
            flex: 0 0 160px;
            color: #e74c3c;
            font-size: 11px;
        }
        .btn-register {
            width: 100%; height: 50px; border: none; border-radius: 8px;
            background: #d4a373; color: white; font-weight: bold;
            cursor: pointer; margin-top: 10px; font-size: 16px;
            transition: background 0.3s;
        }
        .btn-register:hover { background: #c29262; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="registration-container">
        <h2 class="title">Create Your SweetBites Account</h2>
        
        <div class="form-row">
            <div class="form-label">Username</div>
            <div class="field-container">
                <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" placeholder="Choose a username"></asp:TextBox>
            </div>
            <div class="error-message">
                <asp:RequiredFieldValidator ID="rfvUser" runat="server" ControlToValidate="txtUsername" 
                    ErrorMessage="Username is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">Email Address</div>
            <div class="field-container">
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="example@mail.com"></asp:TextBox>
            </div>
            <div class="error-message">
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                    ErrorMessage="Email required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" 
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" 
                    ErrorMessage="Invalid format" ForeColor="Red" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">Password</div>
            <div class="field-container">
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password"></asp:TextBox>
            </div>
            <div class="error-message">
                <asp:RequiredFieldValidator ID="rfvPass" runat="server" ControlToValidate="txtPassword" 
                    ErrorMessage="Password required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">Confirm Password</div>
            <div class="field-container">
                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Repeat password"></asp:TextBox>
            </div>
            <div class="error-message">
                <asp:RequiredFieldValidator ID="rfvConfirm" runat="server" ControlToValidate="txtConfirmPassword" 
                    ErrorMessage="Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CompareValidator ID="cvPassword" runat="server" ControlToValidate="txtConfirmPassword" 
                    ControlToCompare="txtPassword" ErrorMessage="Not matching" ForeColor="Red" Display="Dynamic"></asp:CompareValidator>
            </div>
        </div>

        <div class="form-row">
            <div class="form-label">ID / Passport</div>
            <div class="field-container">
                <asp:FileUpload ID="fuIdentity" runat="server" CssClass="form-control" />
            </div>
            <div class="error-message">
                <asp:RequiredFieldValidator ID="rfvFile" runat="server" ControlToValidate="fuIdentity" 
                    ErrorMessage="Upload required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <asp:Button ID="btnRegister" runat="server" Text="Register Now" CssClass="btn-register" OnClick="btnRegister_Click" />
        
        <div style="margin-top: 15px; text-align: center;">
            <asp:Label ID="lblMessage" runat="server" Font-Size="Small"></asp:Label>
        </div>
    </div>
</asp:Content>