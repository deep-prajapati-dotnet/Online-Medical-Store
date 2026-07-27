<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ConfirmedOrders.aspx.cs" Inherits="ConfirmedOrders" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    ConfirmOrder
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

/* Buttons */
.btn { 
    padding:5px 10px; 
    border:none; 
    color:white; 
    cursor:pointer; 
    border-radius:5px; 
    margin:2px;
    font-size:12px;
}

.pack{ background:#8e44ad; }
.ship{ background:#3498db; }
.deliver{ background:#2ecc71; }
.cancel{ background:#e74c3c; }

/* Status Badge */
.status {
    padding:4px 10px;
    border-radius:20px;
    color:white;
    font-size:12px;
    display:inline-block;
    font-weight:600;
}

/* Status Colors */
.confirmed { background:#3498db; }
.packed { background:#9b59b6; }
.shipped { background:#f39c12; }
.delivered { background:#2ecc71; }
.cancelled { background:#e74c3c; }

/* Grid */
.grid {
    margin-top:15px;
    overflow-x:auto;
}

.grid table {
    width:100%;
    border-collapse:collapse;
    min-width:800px;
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

</style>

<div class="container">

<h2>Order Processing (Admin Panel)</h2>

<div class="grid">

<asp:GridView ID="gvOrders" runat="server" AutoGenerateColumns="false"
    OnRowCommand="gvOrders_RowCommand"
    OnRowDataBound="gvOrders_RowDataBound">

<Columns>

<asp:BoundField DataField="OrderID" HeaderText="Order ID" />
<asp:BoundField DataField="Name" HeaderText="Customer" />
<asp:BoundField DataField="OrderDate" HeaderText="Date" />
<asp:BoundField DataField="TotalAmount" HeaderText="Amount" />

<asp:TemplateField HeaderText="Status">
<ItemTemplate>
    <asp:Label ID="lblStatus" runat="server" 
        Text='<%# Eval("OrderStatus") %>' 
        CssClass="status"></asp:Label>
</ItemTemplate>
</asp:TemplateField>

<asp:TemplateField HeaderText="Actions">
<ItemTemplate>

<asp:Button ID="btnPack" runat="server" Text="Pack"
    CssClass="btn pack"
    CommandName="Pack"
    CommandArgument='<%# Eval("OrderID") %>' />

<asp:Button ID="btnShip" runat="server" Text="Ship"
    CssClass="btn ship"
    CommandName="Ship"
    CommandArgument='<%# Eval("OrderID") %>' />

<asp:Button ID="btnDeliver" runat="server" Text="Deliver"
    CssClass="btn deliver"
    CommandName="Deliver"
    CommandArgument='<%# Eval("OrderID") %>' />

<asp:Button ID="btnCancel" runat="server" Text="Cancel"
    CssClass="btn cancel"
    CommandName="Cancel"
    CommandArgument='<%# Eval("OrderID") %>'
    OnClientClick="return confirm('Cancel this order?');" />

</ItemTemplate>
</asp:TemplateField>

</Columns>
</asp:GridView>

</div>

</div>

</asp:Content>