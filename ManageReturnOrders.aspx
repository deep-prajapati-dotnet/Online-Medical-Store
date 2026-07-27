<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ManageReturnOrders.aspx.cs" Inherits="ManageReturnOrders" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    ReturnOrder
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

/* Title */
h2 {
    text-align:center;
    color:#2c3e50;
}

/* Grid */
.grid {
    width:100%;
    margin-top:15px;
    overflow-x:auto;
}

.grid table {
    width:100%;
    border-collapse:collapse;
    min-width:1000px;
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

/* Buttons */
.btn {
    padding:5px 10px;
    margin:2px;
    border:none;
    color:white;
    border-radius:5px;
    cursor:pointer;
    font-size:12px;
}

.btn.approve { background:#2ecc71; }
.btn.reject { background:#e74c3c; }

.btn.approve:hover { background:#27ae60; }
.btn.reject:hover { background:#c0392b; }

/* Link */
.grid a {
    color:#3498db;
    text-decoration:none;
    font-weight:500;
}

.grid a:hover {
    text-decoration:underline;
}

/* Message Section */
.message-box {
    margin-top:20px;
    padding:15px;
    background:#f8f9fa;
    border-radius:10px;
    display:flex;
    align-items:center;
    gap:10px;
    flex-wrap:wrap;
}

.message-box input {
    padding:6px;
    border:1px solid #ccc;
    border-radius:5px;
    width:250px;
}

/* Save Button */
.save-btn {
    background:#3498db;
}

.save-btn:hover {
    background:#2980b9;
}

/* Label */
#lblMsg {
    display:block;
    margin-top:10px;
    font-weight:600;
}

</style>


<div class="container">

<h2>🔁 Return Orders Management</h2>

<div class="grid">

<asp:GridView ID="gvReturns" runat="server" AutoGenerateColumns="False"
    CssClass="grid" OnRowCommand="gvReturns_RowCommand">

    <Columns>

        <asp:BoundField DataField="ReturnID" HeaderText="Return ID" />
        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
        <asp:BoundField DataField="UserID" HeaderText="User ID" />
        <asp:BoundField DataField="MedicineID" HeaderText="Medicine ID" />
        <asp:BoundField DataField="Qty" HeaderText="Qty" />
        <asp:BoundField DataField="Reason" HeaderText="Reason" />
        <asp:BoundField DataField="Comments" HeaderText="Comments" />
        <asp:BoundField DataField="RequestDate" HeaderText="Date" />
        <asp:BoundField DataField="Status" HeaderText="Status" />

        <asp:TemplateField HeaderText="Image">
            <ItemTemplate>
                <a href='<%# ResolveUrl("~/" + Eval("ImagePath")) %>' target="_blank">
                    View
                </a>
            </ItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Action">
            <ItemTemplate>

                <asp:Button runat="server" Text="Approve"
                    CommandName="Approve"
                    CommandArgument='<%# Eval("ReturnID") %>' CssClass="btn approve" />

                <asp:Button runat="server" Text="Reject"
                    CommandName="Reject"
                    CommandArgument='<%# Eval("ReturnID") %>' CssClass="btn reject" />

            </ItemTemplate>
        </asp:TemplateField>

    </Columns>
</asp:GridView>

</div>

<!-- MESSAGE SECTION -->
<div class="message-box">

<span>Admin Message:</span>

<asp:TextBox ID="txtMsg" runat="server"></asp:TextBox>

<asp:HiddenField ID="hfReturnID" runat="server" />

<asp:Button ID="btnSaveMsg" runat="server" Text="Save"
    CssClass="btn save-btn"
    OnClick="btnSaveMsg_Click" />

</div>

<asp:Label ID="lblMsg" runat="server"></asp:Label>

</div>

</asp:Content>