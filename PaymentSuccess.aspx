<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PaymentSuccess.aspx.cs" Inherits="PaymentSuccess" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Payment Success</title>

<style>

body
{
    font-family: Arial;
    background:#f2f2f2;
}

.receipt-box
{
    width:400px;
    margin:50px auto;
    background:white;
    padding:25px;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.2);
}

.receipt-title
{
    text-align:center;
    font-size:22px;
    font-weight:bold;
    color:#2e7d32;
}

.receipt-sub
{
    text-align:center;
    margin-bottom:20px;
}

.row
{
    display:flex;
    justify-content:space-between;
    margin:10px 0;
    font-size:16px;
}

.label
{
    font-weight:bold;
}

.status
{
    text-align:center;
    color:green;
    font-weight:bold;
    margin-top:10px;
}

.buttons
{
    text-align:center;
    margin-top:20px;
}

.btn
{
    padding:8px 15px;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:14px;
}

.download
{
    background:#1976d2;
    color:white;
}

.confirm
{
    background:#2e7d32;
    color:white;
}

.message
{
    text-align:center;
    margin-top:15px;
    font-weight:bold;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="receipt-box">

<div class="receipt-title">
MEDICAL STORE
</div>

<div class="receipt-sub">
Payment Receipt
</div>

<hr />

<div class="row">
<span class="label">Order Amount</span>
<span>₹ <asp:Label ID="lblAmount" runat="server"></asp:Label></span>
</div>

<div class="row">
<span class="label">Transaction ID</span>
<span><asp:Label ID="lblTxnID" runat="server"></asp:Label></span>
</div>

<div class="row">
<span class="label">Payment Method</span>
<span><asp:Label ID="lblMethod" runat="server" Text="UPI"></asp:Label></span>
</div>

<div class="row">
<span class="label">Payment Date</span>
<span><asp:Label ID="lblDate" runat="server"></asp:Label></span>
</div>

<div class="status">
✔ Payment Successful
</div>

<hr />

<div class="buttons">

<asp:Button ID="btnDownload" runat="server"
Text="Download Slip"
CssClass="btn download"
OnClick="btnDownload_Click" />

&nbsp;&nbsp;

<asp:Button ID="btnConfirmOrder" runat="server"
Text="Confirm Order"
CssClass="btn confirm"
OnClick="btnConfirmOrder_Click" />

&nbsp;&nbsp;

<asp:Button ID="Button1" runat="server"
Text="Home"
PostBackUrl="~/UserHome.aspx"
CssClass="btn confirm" 
Style="background:red; "/>

</div>

<div class="message">
<asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
</div>

</div>

</form>

</body>
</html>