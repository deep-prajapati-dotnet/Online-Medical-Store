<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminSideOrderDetails.aspx.cs" Inherits="AdminSideOrderDetails" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Order Details</title>

<style>
body { font-family: Arial; background:#f4f6f9; }
.container { width:80%; margin:auto; background:white; padding:20px; margin-top:20px; border-radius:10px; }
h2 { margin-bottom:10px; }
</style>

</head>
<body>

<form runat="server">
<div class="container">

<h2>Order Details</h2>

<h3>Customer Info</h3>
<p><b>Name:</b> <asp:Label ID="lblName" runat="server" /></p>
<p><b>Mobile:</b> <asp:Label ID="lblMobile" runat="server" /></p>
<p><b>Address:</b> <asp:Label ID="lblAddress" runat="server" /></p>

<h3>Order Info</h3>
<p><b>Order ID:</b> <asp:Label ID="lblOrderID" runat="server" /></p>
<p><b>Date:</b> <asp:Label ID="lblDate" runat="server" /></p>
<p><b>Status:</b> <asp:Label ID="lblStatus" runat="server" /></p>
<p><b>Payment:</b> <asp:Label ID="lblPayment" runat="server" /></p>

<h3>Medicines</h3>

<asp:GridView ID="gvDetails" runat="server" AutoGenerateColumns="false">
<Columns>
    <asp:BoundField DataField="MedicineName" HeaderText="Medicine" />
    <asp:BoundField DataField="Quantity" HeaderText="Qty" />
    <asp:BoundField DataField="Price" HeaderText="Price" />
    <asp:BoundField DataField="TotalPrice" HeaderText="Total" />
</Columns>
</asp:GridView>

</div>
</form>

</body>
</html>
