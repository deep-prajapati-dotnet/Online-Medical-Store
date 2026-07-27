<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Medicines.aspx.cs" Inherits="Medicines" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Medicines
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
body { 
    font-family: Arial; 
    background:#f4f6f9; 
}

/* Container */
.container { 
    width:96%; 
    margin:auto; 
    background:white; 
    padding:20px; 
    margin-top:20px; 
    border-radius:10px; 
}

/* Inputs */
.container input, 
.container select, 
.container textarea { 
    width:100% !important; 
    padding:7px !important; 
    margin-bottom:8px !important; 
    border:1px solid #ccc !important;
    border-radius:5px !important;
    box-sizing: border-box !important;
}

/* Labels */
label {
    font-weight: bold;
    font-size: 13px;
}

/* Buttons */
.btn { 
    padding:8px 12px; 
    color:white; 
    border:none; 
    border-radius:5px; 
    cursor:pointer; 
}
.add { background:green; } 
.update{ background:blue; } 
.clear{ background:gray; }

/* Checkbox FIX  */
.checkbox-line {
    display: flex;
    align-items: center;
    margin-bottom: 10px;
}
.checkbox-line input {
    margin-right: 6px;
    width: 16px;
    height: 16px;
    cursor: pointer;
}

.checkbox-line label {
    font-size: 14px;
    color: #333;
    cursor: pointer;
}
.checkbox-line:hover label {
    color: #2c3e50;
}

/* Grid FIX */
.grid {
    margin-top: 15px;
    overflow-x: auto;
    border: 1px solid #ddd;
}

/* GridView Table */
.grid table {
    width:100%;
    border-collapse: collapse;
    min-width: 1000px; /* important for scroll */
}

.grid th {
    background:#2c3e50;
    color:white;
    padding:8px;
}

.grid td {
    padding:8px;
    border-bottom:1px solid #ddd;
}

/* Hover */
.grid tr:hover {
    background:#f9f9f9;
}

/* Grid Buttons */
.grid input[type=submit] {
    padding:5px 8px;
    border:none;
    border-radius:4px;
    color:white;
    cursor:pointer;
}

.grid input[value=Edit] {
    background:#3498db;
}

.grid input[value=Delete] {
    background:#e74c3c;
}

/* Image */
img { 
    width:60px; 
    height:60px; 
    border-radius:5px;
}

</style>

<div class="container">

<h2>Medicine Management</h2>

<asp:HiddenField ID="hfID" runat="server" />

<label>Main Category</label>
<asp:DropDownList ID="ddlMain" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlMain_SelectedIndexChanged"></asp:DropDownList>

<label>Sub Category</label>
<asp:DropDownList ID="ddlSub" runat="server"></asp:DropDownList>

<label>Medicine Name</label>
<asp:TextBox ID="txtName" runat="server" />

<label>Price</label>
<asp:TextBox ID="txtPrice" runat="server" />

<label>Stock</label>
<asp:TextBox ID="txtStock" runat="server" />

<label>Manufacturer</label>
<asp:TextBox ID="txtManu" runat="server" />

<label>Expiry Date</label>
<asp:TextBox ID="txtExpiry" runat="server" TextMode="Date" />

<label>Description</label>
<asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" />

<label>Prescription Required</label>
<asp:DropDownList ID="ddlPrescription" runat="server">
    <asp:ListItem Value="Yes">Yes</asp:ListItem>
    <asp:ListItem Value="No">No</asp:ListItem>
</asp:DropDownList>


<div class="checkbox-line">
    <span>Active</span>
    <asp:CheckBox ID="chkActive" runat="server" />
</div>

<label>Upload Image</label>
<asp:FileUpload ID="fuImage" runat="server" />

<br />

<asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn add" OnClick="btnAdd_Click"/>
<asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn update" OnClick="btnUpdate_Click"/>
<asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn clear" OnClick="btnClear_Click"/>

<!-- Grid -->
<div class="grid">

<asp:GridView ID="gvMed" runat="server" AutoGenerateColumns="false"
    DataKeyNames="MedicineID"
    OnRowCommand="gvMed_RowCommand">

<Columns>

<asp:BoundField DataField="MedicineID" HeaderText="ID" />
<asp:BoundField DataField="MedicineName" HeaderText="Name" />
<asp:BoundField DataField="MainCategoryName" HeaderText="Main Category" />
<asp:BoundField DataField="SubCategoryName" HeaderText="Sub Category" />
<asp:BoundField DataField="Price" HeaderText="Price" />
<asp:BoundField DataField="StockQty" HeaderText="Stock" />
<asp:BoundField DataField="Manufacturer" HeaderText="Manufacturer" />
<asp:BoundField DataField="ExpiryDate" HeaderText="Expiry" />
<asp:BoundField DataField="Description" HeaderText="Description" />
<asp:BoundField DataField="IsPrescriptionRequired" HeaderText="Prescription" />
<asp:CheckBoxField DataField="IsActive" HeaderText="Active" />

<asp:TemplateField HeaderText="Image">
<ItemTemplate>
    <img src='<%# ResolveUrl(Eval("ImagePath").ToString()) %>' />
</ItemTemplate>
</asp:TemplateField>

<asp:TemplateField>
<ItemTemplate>
    <asp:Button runat="server" Text="Edit"
        CommandName="EditRow"
        CommandArgument='<%# Eval("MedicineID") %>' />

    <asp:Button runat="server" Text="Delete"
        CommandName="DeleteRow"
        CommandArgument='<%# Eval("MedicineID") %>'
        OnClientClick="return confirm('Are you sure?');" />
</ItemTemplate>
</asp:TemplateField>

</Columns>
</asp:GridView>

</div>
<asp:Label ID="lblMsg" runat="server"></asp:Label>
</div>
</asp:Content>