<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Orders.aspx.cs" Inherits="Orders" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Orders
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
body { 
    font-family: 'Segoe UI', Tahoma; 
    background:#eef1f5; 
    margin:0;
}

/* Container */
.container { 
    width:95%; 
    margin:20px auto; 
    background:white; 
    padding:20px; 
    border-radius:10px; 
    box-shadow:0 3px 12px rgba(0,0,0,0.1);
}

h2 {
    text-align:center;
    color:#2c3e50;
}

/* Filter Section */
.filter-box {
    display:flex;
    flex-wrap:wrap;
    gap:15px;
    align-items:center;
    margin-bottom:15px;
}

.filter-box label {
    font-weight:600;
    font-size:13px;
}

.filter-box input, .filter-box select {
    padding:6px;
    border:1px solid #ccc;
    border-radius:5px;
}

/* Buttons */
.btn { 
    padding:6px 10px; 
    border:none; 
    color:white; 
    cursor:pointer; 
    border-radius:5px;
    font-size:12px;
}

.green{ background:#2ecc71; }
.blue{ background:#3498db; }
.red{ background:#e74c3c; }
.black{ background:#000000; }
.orange{ background:#f39c12; }

/* Grid */
.grid {
    overflow-x:auto;
    margin-top:10px;
}

.grid table {
    width:100%;
    border-collapse:collapse;
    min-width:1000px;
}

.grid th {
    background:#34495e;
    color:white;
    padding:8px;
    font-size:13px;
}

.grid td {
    padding:8px;
    border-bottom:1px solid #ddd;
    font-size:13px;
}

.grid tr:hover {
    background:#f9f9f9;
}

/* Action buttons spacing */
.grid input[type=submit] {
    margin:2px;
}

/* Special button style */
.view-btn {
    background:#8e44ad;
}

</style>

</head>

<div class="container">

<h2>Orders Management</h2>

<!-- FILTER -->
<div class="filter-box">

<label>Filter by Status</label>
<asp:DropDownList ID="ddlStatus" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlStatus_SelectedIndexChanged">
    <asp:ListItem Value="All">All</asp:ListItem>
    <asp:ListItem>Pending</asp:ListItem>
    <asp:ListItem>Confirmed</asp:ListItem>
    <asp:ListItem>Delivered</asp:ListItem>
    <asp:ListItem>Cancelled</asp:ListItem>
</asp:DropDownList>

<label>Filter by Date</label>
<label>From</label>
<asp:TextBox ID="txtFromDate" runat="server" TextMode="Date"></asp:TextBox>

<label>To</label>
<asp:TextBox ID="txtToDate" runat="server" TextMode="Date"></asp:TextBox>

<asp:Button ID="btnDateFilter" runat="server" Text="Filter"
    CssClass="btn blue"
    OnClick="btnDateFilter_Click" />

<asp:Button ID="btnDateReset" runat="server" Text="Reset"
    CssClass="btn black"
    OnClick="btnDateReset_Click" />

</div>

<!-- GRID -->
<div class="grid">

<asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false"
    DataKeyNames="OrderID"
    OnRowDataBound="gvOrders_RowDataBound"
    OnRowCommand="gvOrders_RowCommand">

<Columns>

<asp:BoundField DataField="OrderID" HeaderText="Order ID" />
<asp:BoundField DataField="Name" HeaderText="User" />
<asp:BoundField DataField="OrderDate" HeaderText="Date" />
<asp:BoundField DataField="OrderPriority" HeaderText="Priority" />
<asp:BoundField DataField="TotalAmount" HeaderText="Amount" />
<asp:BoundField DataField="PaymentMethod" HeaderText="Payment" />
<asp:BoundField DataField="PaymentStatus" HeaderText="Payment Status" />
<asp:BoundField DataField="OrderStatus" HeaderText="Status" />

<asp:TemplateField HeaderText="Actions">
<ItemTemplate>

<asp:Button runat="server" Text="Confirm"
    CssClass="btn blue"
    CommandName="Confirm"
    CommandArgument='<%# Eval("OrderID") %>' />

<asp:Button runat="server" Text="Deliver"
    CssClass="btn green"
    CommandName="Deliver"
    CommandArgument='<%# Eval("OrderID") %>' />

<asp:Button runat="server" Text="Cancel"
    CssClass="btn red"
    CommandName="Cancel"
    CommandArgument='<%# Eval("OrderID") %>'
    OnClientClick="return confirm('Cancel this order?');" />

<asp:Button runat="server" Text="View"
    CssClass="btn orange"
    PostBackUrl='<%# "AdminSideOrderDetails.aspx?oid=" + Eval("OrderID") %>' />

<asp:Button ID="btnInvoice" runat="server" Text="Bill"
    CssClass="btn black"
    PostBackUrl='<%# "AdminSide_GenerateBill.aspx?oid=" + Eval("OrderID") %>' />

</ItemTemplate>
</asp:TemplateField>

<asp:TemplateField HeaderText="Prescription">
<ItemTemplate>

<asp:Button runat="server" Text="View"
    CssClass="btn view-btn"
    PostBackUrl='<%# "PrescriptionManagement.aspx?uid=" + Eval("UserID") + "&oid=" + Eval("OrderID") %>' />

</ItemTemplate>
</asp:TemplateField>

</Columns>
</asp:GridView>

</div>

</div>

    </asp:Content>