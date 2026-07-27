<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PrescriptionManagement.aspx.cs" Inherits="PrescriptionManagement" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Prescriptions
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

/* Message */
#lblMsg {
    display:block;
    margin-bottom:10px;
    font-size:14px;
}

/* Buttons */
.btn {
    padding:5px 10px;
    border:none;
    color:white;
    cursor:pointer;
    border-radius:5px;
    font-size:12px;
    margin:2px;
}

.approve { background:#2ecc71; }
.reject { background:#e74c3c; }

.approve:hover { background:#27ae60; }
.reject:hover { background:#c0392b; }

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

/* Link */
.grid a {
    color:#3498db;
    text-decoration:none;
    font-weight:500;
}

.grid a:hover {
    text-decoration:underline;
}

/* Status Badge (optional styling) */
.status {
    padding:4px 8px;
    border-radius:10px;
    font-size:12px;
    color:white;
}

</style>

<div class="container">

<h2>Prescription Management</h2>

<asp:Label ID="lblMsg" runat="server" ForeColor="Red" Font-Bold="true"></asp:Label>

<div class="grid">

<asp:GridView ID="gvPrescription" runat="server" AutoGenerateColumns="false"
    OnRowCommand="gvPrescription_RowCommand">

<Columns>

<asp:BoundField DataField="PrescriptionID" HeaderText="ID" />
<asp:BoundField DataField="PrescriptionType" HeaderText="Type" />
<asp:BoundField DataField="UploadDate" HeaderText="Upload Date" />
<asp:BoundField DataField="ExpiryDate" HeaderText="Expiry" />
<asp:BoundField DataField="Status" HeaderText="Status" />

<asp:TemplateField HeaderText="View">
<ItemTemplate>
<a href='<%# ResolveUrl("~/Prescriptions/" + Eval("FilePath")) %>' target="_blank">
    View File
</a>
</ItemTemplate>
</asp:TemplateField>

<asp:TemplateField HeaderText="Action">
<ItemTemplate>

<asp:Button runat="server" Text="Approve"
    CssClass="btn approve"
    CommandName="Approve"
    CommandArgument='<%# Eval("PrescriptionID") %>' />

<asp:Button runat="server" Text="Reject"
    CssClass="btn reject"
    CommandName="Reject"
    CommandArgument='<%# Eval("PrescriptionID") %>' />

</ItemTemplate>
</asp:TemplateField>

</Columns>

</asp:GridView>

</div>

</div>
</asp:Content>