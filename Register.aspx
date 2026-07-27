<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Register.aspx.cs" Inherits="Register" %>

<!DOCTYPE html>

<html>
<head runat="server">
<title>User Registration</title>

<style>

body{
    margin:0;
    padding:0;
    font-family:Segoe UI;
    background: linear-gradient(135deg, #e3f2fd, #bbdefb);
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* CARD */

.register-box{
    width:420px;
    background:white;
    padding:35px;
    border-radius:10px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.register-box h2{
    text-align:center;
    margin-bottom:25px;
    color:#333;
}

/* INPUT */

.textbox{
    width:100%;
    padding:10px;
    border:1px solid #ccc;
    border-radius:6px;
    margin-top:5px;
    margin-bottom:18px;
    font-size:14px;
}

/* BUTTONS */

.btnMain{
    width:100%;
    background:#28a745;
    border:none;
    color:white;
    padding:11px;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
}

.btnMain:hover{
    background:#218838;
}

.btnSecondary{
    width:100%;
    background:#007bff;
    border:none;
    color:white;
    padding:10px;
    font-size:15px;
    border-radius:6px;
    margin-top:10px;
    cursor:pointer;
}

.btnSecondary:hover{
    background:#0069d9;
}

/* MESSAGE */

.msg{
    display:block;
    text-align:center;
    margin-top:10px;
}

.timer{
    display:block;
    text-align:center;
    margin-top:5px;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="register-box">

<h2>💊 Customer Registration</h2>

<!-- STEP 1 -->

<asp:Panel ID="pnlStep1" runat="server">

Name
<asp:TextBox ID="txtName" runat="server" CssClass="textbox"></asp:TextBox>

Email
<asp:TextBox ID="txtEmail" runat="server" CssClass="textbox"></asp:TextBox>

Mobile
<asp:TextBox ID="txtMobile" runat="server" CssClass="textbox"></asp:TextBox>

Address
<asp:TextBox ID="txtAddress" runat="server" CssClass="textbox"></asp:TextBox>

<asp:Button ID="btnSendOTP" runat="server"
Text="Next & Send OTP"
CssClass="btnMain"
OnClick="btnSendOTP_Click" />

</asp:Panel>

<!-- STEP 2 -->

<asp:Panel ID="pnlStep2" runat="server" Visible="false">

Password
<asp:TextBox ID="txtPassword" runat="server"
TextMode="Password"
CssClass="textbox"></asp:TextBox>

Confirm Password
<asp:TextBox ID="txtConfirm" runat="server"
TextMode="Password"
CssClass="textbox"></asp:TextBox>

OTP
<asp:TextBox ID="txtOTP" runat="server"
CssClass="textbox"></asp:TextBox>

<asp:Button ID="btnRegister" runat="server"
Text="Register"
CssClass="btnMain"
OnClick="btnRegister_Click" />

<asp:HiddenField ID="hfExpiry" runat="server" />

<asp:Button ID="btnResendOTP" runat="server"
Text="Resend OTP"
Enabled="false"
CssClass="btnSecondary"
OnClick="btnResendOTP_Click" />

</asp:Panel>

<br />

<asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

<asp:Label ID="lblTimer" runat="server" ForeColor="Red" CssClass="timer"></asp:Label>

</div>

<script>

var timerInterval;

function startTimer() {

clearInterval(timerInterval);

var expiryStr = document.getElementById('<%= hfExpiry.ClientID %>').value;
var expiryTime = new Date(expiryStr).getTime();

timerInterval = setInterval(function () {

var now = new Date().getTime();
var distance = expiryTime - now;

if (distance <= 0) {

clearInterval(timerInterval);

document.getElementById('<%= lblTimer.ClientID %>').innerHTML =
"⏰ OTP expired. You can resend.";

document.getElementById('<%= btnResendOTP.ClientID %>').disabled = false;

return;

}

var minutes = Math.floor(distance / (1000 * 60));
var seconds = Math.floor((distance % (1000 * 60)) / 1000);

document.getElementById('<%= lblTimer.ClientID %>').innerHTML =
"OTP expires in " + minutes + "m " + seconds + "s";

}, 1000);

}

</script>

</form>
</body>
</html>
