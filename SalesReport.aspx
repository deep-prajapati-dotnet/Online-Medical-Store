<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SalesReport.aspx.cs" Inherits="SalesReport" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    sales Report
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background:#eef1f5;
    margin:0;
}
@media print {
    .topbar,
    .sidebar
     {
        display: none !important;
    }
}
@media print {
    div
     {
        overflow:visible !important;
    }
}

/* Container */
.container {
    width:100%;
    margin:20px auto;
}

/* Title */
h2 {
    text-align:center;
    color:#2c3e50;
}

/* FILTER BOX */
.filter-box {
    background:white;
    padding:15px;
    border-radius:10px;
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
    display:flex;
    flex-wrap:wrap;
    gap:15px;
    align-items:center;
    margin-bottom:20px;
}

.filter-box input,
.filter-box select {
    padding:6px;
    border:1px solid #ccc;
    border-radius:5px;
}

.btn {
    padding:6px 12px;
    border:none;
    border-radius:5px;
    background:#3498db;
    color:white;
    cursor:pointer;
}

/* CARDS */
.cards {
    display:flex;
    flex-wrap:wrap;
    gap:15px;
    justify-content:center;
}

.card {
    width:156px;
    padding:15px;
    background:white;
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
    border-radius:10px;
    text-align:center;
    font-weight:600;
}

.card span {
    display:block;
    margin-top:8px;
    font-size:18px;
    color:#2c3e50;
}

/* GRAPH */
.graph {
    margin-top:20px;
    background:white;
    padding:20px;
    border-radius:10px;
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
}

.bar-bg {
    background:#eee;
    border-radius:10px;
    margin-top:5px;
}

.bar-fill {
    height:20px;
    border-radius:10px;
    background:#2ecc71;
}

/* GRID */
.grid {
    margin-top:20px;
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
}

.grid td {
    padding:10px;
    border-bottom:1px solid #ddd;
}

.grid tr:hover {
    background:#f9f9f9;
}

/* PRINT BUTTON */
.print-btn {
    margin-top:15px;
    background:#2c3e50;
}

</style>

<div class="container">

<h2>📊 Sales Report</h2>

<!-- FILTER -->
<div class="filter-box">

<label>From</label>
<asp:TextBox ID="txtFrom" runat="server" TextMode="Date"></asp:TextBox>

<label>To</label>
<asp:TextBox ID="txtTo" runat="server" TextMode="Date"></asp:TextBox>

<label>Method</label>
<asp:DropDownList ID="ddlMethod" runat="server">
    <asp:ListItem Value="All">All</asp:ListItem>
    <asp:ListItem Value="UPI">UPI</asp:ListItem>
    <asp:ListItem Value="COD">COD</asp:ListItem>
</asp:DropDownList>

<label>Status</label>
<asp:DropDownList ID="ddlPayStatus" runat="server">
    <asp:ListItem Value="All">All</asp:ListItem>
    <asp:ListItem Value="Paid">Paid</asp:ListItem>
    <asp:ListItem Value="Pending">Pending</asp:ListItem>
</asp:DropDownList>

<asp:Button ID="btnFilter" runat="server" Text="Apply"
    CssClass="btn"
    OnClick="btnFilter_Click" />

</div>

<!-- CARDS -->
<div class="cards">

<div class="card">💰 Total Sales<span><asp:Label ID="lblTotal" runat="server" /></span></div>
<div class="card">💳 UPI<span><asp:Label ID="lblUPI" runat="server" /></span></div>
<div class="card">📦 COD Paid<span><asp:Label ID="lblCOD" runat="server" /></span></div>
<div class="card">⏳ COD Pending<span><asp:Label ID="lblPending" runat="server" /></span></div>
<div class="card">🔁 Returns<span><asp:Label ID="lblReturn" runat="server" /></span></div>

</div>

<!-- GRAPH -->
<div class="graph">
<h3>Sales Graph</h3>

<asp:Repeater ID="rptGraph" runat="server">
<ItemTemplate>
<div>
    <%# Eval("Date") %> - ₹ <%# Eval("Total") %>
    <div class="bar-bg">
        <div class="bar-fill" style='<%# "width:" + Eval("Percent") + "%;" %>'></div>
    </div>
</div>
</ItemTemplate>
</asp:Repeater>

</div>

<!-- TABLE -->
<div class="grid">
<asp:GridView ID="gvReport" runat="server" AutoGenerateColumns="true"></asp:GridView>
</div>

<!-- PRINT -->
<asp:Button ID="btnPrint" runat="server" Text="Print"
    CssClass="btn print-btn"
    OnClientClick="window.print(); return false;" />

</div>
</asp:Content>