<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ManageUser.aspx.cs" Inherits="ManageUser" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Misuse Report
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
    margin:25px auto; 
    background:white; 
    padding:25px; 
    border-radius:12px; 
    box-shadow:0 4px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align:center;
    color:#2c3e50;
}

/* Buttons */
.btn { 
    padding:6px 12px; 
    border:none; 
    color:white; 
    border-radius:6px; 
    cursor:pointer;
    font-size:13px;
    font-weight:600;
    margin:2px;
    transition:0.3s;
}

.block { background:#e74c3c; }
.unblock { background:#2ecc71; }

.block:hover {
    background:#c0392b;
}

.unblock:hover {
    background:#27ae60;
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

</style>

<div class="container">

<h2>User Management</h2>

<div class="grid">

<asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="false"
    OnRowCommand="gvUsers_RowCommand">

<Columns>

<asp:BoundField DataField="UserID" HeaderText="ID" />
<asp:BoundField DataField="Name" HeaderText="Name" />
<asp:BoundField DataField="Email" HeaderText="Email" />
<asp:BoundField DataField="Mobile" HeaderText="Mobile" />

<asp:CheckBoxField DataField="IsActive" HeaderText="Active" />

<asp:TemplateField HeaderText="Action">
<ItemTemplate>

<asp:Button ID="btnBlock" runat="server" Text="Block"
    CssClass="btn block"
    CommandName="Block"
    CommandArgument='<%# Eval("UserID") %>' />

<asp:Button ID="btnUnblock" runat="server" Text="Unblock"
    CssClass="btn unblock"
    CommandName="Unblock"
    CommandArgument='<%# Eval("UserID") %>' />

</ItemTemplate>
</asp:TemplateField>

</Columns>
</asp:GridView>

</div>

</div>
 </asp:Content>