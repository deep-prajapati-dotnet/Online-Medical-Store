<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OrderSlip.aspx.cs" Inherits="OrderSlip" 
    MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Order Slip
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
@media print {
    .top-nav,
    .footer,
    #sidebar,
    #categorySidebar {
        display: none !important;
    }
}
body{
font-family:Arial;
background:#f5f5f5;
}

.invoice{
width:800px;
margin:auto;
background:white;
padding:30px;
border:1px solid #ccc;
}

h2{
text-align:center;
margin-bottom:5px;
}

.header{
text-align:center;
margin-bottom:20px;
}

table{
width:100%;
border-collapse:collapse;
margin-top:15px;
}

table th{
background:#f2f2f2;
padding:10px;
border:1px solid #ddd;
}

table td{
padding:8px;
border:1px solid #ddd;
}

.info{
margin-top:15px;
}

.printbtn{
margin-top:20px;
padding:10px 20px;
background:#28a745;
color:white;
border:none;
cursor:pointer;
font-size:16px;
}

.totalbox{
text-align:right;
font-size:18px;
margin-top:10px;
font-weight:bold;
}

</style>


<div class="invoice">

<div class="header">
<h2>Alpha Medical Store</h2>
<p>Order Invoice</p>
</div>

<hr />

<div class="info">

<b>Order ID :</b>
<asp:Label ID="lblOrderID" runat="server"></asp:Label>

<br /><br />

<b>Order Date :</b>
<asp:Label ID="lblOrderDate" runat="server"></asp:Label>

<br /><br />

<b>Customer :</b>
<asp:Label ID="lblCustomer" runat="server"></asp:Label>

<br /><br />

<b>Email :</b>
<asp:Label ID="lblEmail" runat="server"></asp:Label>

<br /><br />

<b>Payment Method :</b>
<asp:Label ID="lblPayment" runat="server"></asp:Label>

</div>

<h3 style="margin-top:25px;">Ordered Medicines</h3>

<asp:GridView ID="gvSlip" runat="server" AutoGenerateColumns="false">

<Columns>

<asp:BoundField DataField="MedicineName" HeaderText="Medicine Name" />

<asp:BoundField DataField="Quantity" HeaderText="Quantity" />

<asp:BoundField DataField="Price" HeaderText="Price" />

<asp:BoundField DataField="Total" HeaderText="Total" />

</Columns>

</asp:GridView>

<div class="totalbox">

Total Amount :
₹ <asp:Label ID="lblTotal" runat="server"></asp:Label>

</div>

<center>

<button type="button" class="printbtn" onclick="window.print()">
Print / Save PDF
</button>

</center>

</div>
</asp:Content>