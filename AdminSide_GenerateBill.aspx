<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminSide_GenerateBill.aspx.cs" Inherits="AdminSide_GenerateBill" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Bills
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
.medicine-page {
    font-family: Arial !important;
    text-align:center !important;
    margin-top:0 !important;  
}
.btn { padding:10px 20px; background:#2ecc71; color:white; border:none; cursor:pointer; }
</style>

<div class="medicine-page">
    <h2>Generate Invoice</h2>

<asp:Button ID="btnDownload" runat="server" Text="Download Invoice PDF"
    CssClass="btn" OnClick="btnDownload_Click" />
</div>


</asp:Content>