<%@ Page Language="C#" AutoEventWireup="true" CodeFile="VerifyPayment.aspx.cs" Inherits="VerifyPayment" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Verifying Payment</title>

<!-- Auto Redirect After 3 Seconds -->
<meta http-equiv="refresh" content="3;url=PaymentSuccess.aspx?amt=<%=Request.QueryString["amt"] %>" />

<style>

body
{
    margin:0;
    font-family:Arial;
    background:#f2f2f2;
}

.verify-box
{
    width:420px;
    background:white;
    margin:120px auto;
    padding:40px;
    text-align:center;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.15);
}

.title
{
    font-size:24px;
    font-weight:bold;
    color:#333;
    margin-bottom:10px;
}

.subtitle
{
    color:#666;
    margin-bottom:30px;
}

.spinner
{
    width:60px;
    height:60px;
    border:6px solid #eee;
    border-top:6px solid #2e7d32;
    border-radius:50%;
    animation: spin 1s linear infinite;
    margin:0 auto 25px auto;
}

@keyframes spin
{
    0%{ transform:rotate(0deg); }
    100%{ transform:rotate(360deg); }
}

.steps
{
    font-size:14px;
    color:#777;
    margin-top:20px;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="verify-box">

<div class="title">
Verifying Your Payment
</div>

<div class="subtitle">
Please wait while we confirm your transaction
</div>

<div class="spinner"></div>

<div class="steps">
Connecting to payment server... <br />
Checking transaction status... <br />
Confirming payment...
</div>

</div>

</form>

</body>
</html>