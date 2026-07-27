<%@ Page Language="C#" AutoEventWireup="true" CodeFile="StockManagement.aspx.cs" Inherits="StockManagement" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Stock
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

/* Input */
.container input {
    width:60px;
    padding:5px;
    border:1px solid #ccc;
    border-radius:5px;
    text-align:center;
}

/* Buttons */
.btn {
    padding:5px 10px;
    border:none;
    color:white;
    border-radius:5px;
    cursor:pointer;
    font-size:12px;
    margin:2px;
}

.update { background:#3498db; }

.update:hover {
    background:#2980b9;
}

/* Low Stock Alert */
.low { 
    background:#e74c3c; 
    color:white; 
    padding:3px 8px; 
    border-radius:10px;
    font-size:12px;
    font-weight:600;
}

/* Grid */
.grid {
    margin-top:15px;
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

/* Align stock update section */
.stock-box {
    display:flex;
    align-items:center;
    gap:5px;
}

</style>

<div class="container">

<h2>Stock Management</h2>

<div class="grid">

<asp:GridView ID="gvStock" runat="server" AutoGenerateColumns="false"
    OnRowDataBound="gvStock_RowDataBound"
    OnRowCommand="gvStock_RowCommand">

<Columns>

<asp:BoundField DataField="MedicineID" HeaderText="ID" />
<asp:BoundField DataField="MedicineName" HeaderText="Medicine" />
<asp:BoundField DataField="Price" HeaderText="Price" />

<asp:TemplateField HeaderText="Stock">
<ItemTemplate>
    <asp:Label ID="lblStock" runat="server" Text='<%# Eval("StockQty") %>'></asp:Label>
</ItemTemplate>
</asp:TemplateField>

<asp:TemplateField HeaderText="Update Stock">
<ItemTemplate>

<div class="stock-box">

<asp:TextBox ID="txtQty" runat="server"></asp:TextBox>

<asp:Button runat="server" Text="Add"
    CssClass="btn update"
    CommandName="AddStock"
    CommandArgument='<%# Eval("MedicineID") %>' />

<asp:Button runat="server" Text="Remove"
    CssClass="btn update"
    CommandName="RemoveStock"
    CommandArgument='<%# Eval("MedicineID") %>' />

</div>

</ItemTemplate>
</asp:TemplateField>

<asp:TemplateField HeaderText="Alert">
<ItemTemplate>
    <asp:Label ID="lblAlert" runat="server"></asp:Label>
</ItemTemplate>
</asp:TemplateField>

</Columns>
</asp:GridView>

</div>

</div>
</asp:Content>