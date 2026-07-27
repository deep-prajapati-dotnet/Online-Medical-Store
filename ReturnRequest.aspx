<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReturnRequest.aspx.cs" Inherits="ReturnRequest" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Return Request
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        .box {
            width: 450px;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
            margin: 30px auto;
            font-family: Arial;
        }
        .btn {
            background-color: #ff6666;
            color: white;
            padding: 8px 18px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }
        .btn:hover {
            background-color: #ff3333;
        }
    </style>


<div class="box">

    <h2>Return Request</h2>

    <b>Order ID:</b> <asp:Label ID="lblOrderID" runat="server" /><br /><br />
    <b>Medicine:</b> <asp:Label ID="lblMedicine" runat="server" /><br /><br />
    <b>Quantity:</b> <asp:Label ID="lblQty" runat="server" /><br /><br />

    <b>Reason for Return:</b><br />
    <asp:DropDownList ID="ddlReason" runat="server" Width="100%">
        <asp:ListItem>Select Reason</asp:ListItem>
        <asp:ListItem>Wrong Product Delivered</asp:ListItem>
        <asp:ListItem>Product Damaged</asp:ListItem>
        <asp:ListItem>Expired Medicine</asp:ListItem>
        <asp:ListItem>Not Needed Anymore</asp:ListItem>
        <asp:ListItem>Other</asp:ListItem>
    </asp:DropDownList>
    <br /><br />

    <b>Comments (optional):</b><br />
    <asp:TextBox ID="txtComment" runat="server"
        TextMode="MultiLine" Width="100%" Height="60"></asp:TextBox>
    <br /><br />

    <asp:Button ID="btnSubmit" runat="server"
        Text="Submit Return Request"
        CssClass="btn"
        OnClick="btnSubmit_Click" />
    
    <br /><br />
    <asp:Label ID="lblMsg" runat="server" ForeColor="Green" />

</div>

</asp:Content>