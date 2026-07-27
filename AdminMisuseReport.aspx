<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminMisuseReport.aspx.cs" Inherits="AdminMisuseReport"  MasterPageFile="~/AdminMaster.master" %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Misuse Report
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
/* Page Title */
.page-title {
    font-size:22px;
    font-weight:600;
    color:#2c3e50;
    margin-bottom:5px;
}

/* Subtitle */
.page-subtitle {
    font-size:14px;
    color:#e74c3c;
    margin-bottom:15px;
}

/* Card container */
.report-box {
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
}

/* Grid styling */
.grid {
    margin-top:10px;
    overflow-x:auto;
}

.grid table {
    width:100%;
    border-collapse:collapse;
}

.grid th {
    background:#34495e;
    color:white;
    padding:10px;
    font-size:13px;
}

.grid td {
    padding:10px;
    border-bottom:1px solid #ddd;
    font-size:13px;
}

.grid tr:hover {
    background:#f9f9f9;
}

/* Warning highlight */
.warning {
    background:#fdecea !important;
}

</style>

<div class="report-box">

    <div class="page-title">🚫 Medicine Misuse Reports</div>
    <div class="page-subtitle">⚠️ Same Medicine Ordered More Than 3 Times in Last 7 Days</div>

    <div class="grid">
        <asp:GridView ID="gvMisuse" runat="server"
            AutoGenerateColumns="true"
            BorderWidth="0"
            Width="100%">
        </asp:GridView>
    </div>

</div>

</asp:Content>