<%@ Page Title="Feedback" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .feedback-container {
            max-width: 600px;
            margin: 40px auto;
            background: #fff;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .form-group { margin-bottom: 20px; }
        .label-style { display: block; font-weight: bold; margin-bottom: 8px; color: #333; }
        .input-style { width: 100%; padding: 12px; border: 1px solid #ccc; border-radius: 5px; box-sizing: border-box; }
        .btn-submit { width: 100%; padding: 12px; background-color: #d4a373; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px; }
        .btn-submit:hover { background-color: #c29262; }
    </style>

    <div class="feedback-container">
        <h2 style="text-align:center; color:#d4a373;">Customer Feedback</h2>
        <p style="text-align:center; color:#666;">We value your opinion about AlfarsiCo services.</p>

        <div class="form-group">
            <asp:Label ID="lblEmail" runat="server" Text="Email:" CssClass="label-style"></asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-style" placeholder="example@mail.com"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" 
                ErrorMessage="* Email is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <asp:Label ID="lblSubject" runat="server" Text="Subject:" CssClass="label-style"></asp:Label>
            <asp:DropDownList ID="ddlSubject" runat="server" CssClass="input-style">
                <asp:ListItem Text="General Inquiry" Value="General"></asp:ListItem>
                <asp:ListItem Text="Service Complaint" Value="Complaint"></asp:ListItem>
                <asp:ListItem Text="Suggestion" Value="Suggestion"></asp:ListItem>
            </asp:DropDownList>
        </div>

        <div class="form-group">
            <asp:Label ID="lblComments" runat="server" Text="Your Comments:" CssClass="label-style"></asp:Label>
            <asp:TextBox ID="txtComments" runat="server" TextMode="MultiLine" Rows="5" CssClass="input-style"></asp:TextBox>
            <asp:RequiredFieldValidator ID="rfvComments" runat="server" ControlToValidate="txtComments" 
                ErrorMessage="* Please write your comments" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <asp:Button ID="btnSubmitFeedback" runat="server" Text="Submit Feedback" CssClass="btn-submit" OnClick="btnSubmitFeedback_Click" />
    </div>
</asp:Content>