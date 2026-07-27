<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ManagePayments.aspx.cs" Inherits="ManagePayments" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Payments
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
body { 
    font-family: 'Segoe UI', Tahoma, sans-serif; 
    background:#eef1f5; 
    margin:0;
}

/* Container */
.container { 
    width:95%; 
    margin:20px auto; 
    background:white; 
    padding:25px; 
    border-radius:12px; 
    box-shadow:0 3px 12px rgba(0,0,0,0.1);
}

h2 {
    text-align:center;
    color:#2c3e50;
}

/* Filter Box */
.filter-box {
    display:flex;
    flex-wrap:wrap;
    gap:10px;
    align-items:center;
    margin-bottom:15px;
}

.container input, 
.container select { 
    padding:6px; 
    border:1px solid #ccc;
    border-radius:5px;
}

/* Button */
.btn {
    padding:6px 12px;
    background:#3498db;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.btn:hover {
    background:#2980b9;
}

/* Summary Cards */
.summary {
    display:flex;
    gap:15px;
    flex-wrap:wrap;
    margin:15px 0;
}

.card {
    background:#f8f9fa;
    padding:15px;
    border-radius:10px;
    min-width:180px;
    text-align:center;
    font-weight:600;
    box-shadow:0 2px 8px rgba(0,0,0,0.05);
}

.card span {
    display:block;
    margin-top:5px;
    font-size:18px;
    color:#2c3e50;
}

/* Grid */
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
}

.grid td {
    padding:10px;
    border-bottom:1px solid #ddd;
}

.grid tr:hover {
    background:#f9f9f9;
}

/* Action Button */
.action-btn {
    background:#2ecc71;
}

.action-btn:hover {
    background:#27ae60;
}

</style>

</head>

<div class="container">

<h2>Manage Payments</h2>

<!-- FILTER -->
<div class="filter-box">

<label>From</label>
<asp:TextBox ID="txtFrom" runat="server" TextMode="Date"></asp:TextBox>

<label>To</label>
<asp:TextBox ID="txtTo" runat="server" TextMode="Date"></asp:TextBox>

<label>Type</label>
<asp:DropDownList ID="ddlType" runat="server">
    <asp:ListItem Value="All">All</asp:ListItem>
    <asp:ListItem Value="UPI">UPI</asp:ListItem>
    <asp:ListItem Value="COD">COD</asp:ListItem>
</asp:DropDownList>

<asp:Button ID="btnFilter" runat="server" Text="Filter" CssClass="btn"
    OnClick="btnFilter_Click" />

</div>

<!-- SUMMARY -->
<div class="summary">

<div class="card">💳 Online<span>₹ <asp:Label ID="lblOnline" runat="server" /></span></div>
<div class="card">📦 COD<span>₹ <asp:Label ID="lblCOD" runat="server" /></span></div>
<div class="card">⏳ Pending COD<span>₹ <asp:Label ID="lblPendingCOD" runat="server" /></span></div>

</div>

<!-- GRID -->
<div class="grid">

<asp:GridView ID="gvPayments" runat="server" AutoGenerateColumns="false"
    OnRowCommand="gvPayments_RowCommand">

<Columns>

<asp:BoundField DataField="OrderID" HeaderText="Order ID" />
<asp:BoundField DataField="Name" HeaderText="Customer" />
<asp:BoundField DataField="TotalAmount" HeaderText="Amount" />
<asp:BoundField DataField="PaymentMethod" HeaderText="Method" />
<asp:BoundField DataField="PaymentStatus" HeaderText="Status" />

<asp:TemplateField HeaderText="Action">
<ItemTemplate>

<asp:Button ID="btnPaid" runat="server" Text="Mark Paid"
    CssClass="btn action-btn"
    CommandName="MarkPaid"
    CommandArgument='<%# Eval("OrderID") %>'
    Visible='<%# Eval("PaymentMethod").ToString()=="COD" && Eval("PaymentStatus").ToString()=="Pending" %>' />

</ItemTemplate>
</asp:TemplateField>

</Columns>

</asp:GridView>

</div>

</div>

</asp:Content>