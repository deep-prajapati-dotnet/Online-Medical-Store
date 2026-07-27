<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>

<!DOCTYPE html>

<html>
<head runat="server">
<title>Forgot Password</title>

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

.forgot-box{
    width:420px;
    background:white;
    padding:35px;
    border-radius:10px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.forgot-box h2{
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
    margin-bottom:10px;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="forgot-box">

<h2>🔐 Reset Password</h2>

<!-- PANEL 1 : EMAIL -->

<asp:Panel ID="pnlEmail" runat="server">

Email
<asp:TextBox ID="txtEmail" runat="server" CssClass="textbox"></asp:TextBox>

<asp:Button ID="btnSendOTP" runat="server"
Text="Send OTP"
CssClass="btnMain"
OnClick="btnSendOTP_Click" />

</asp:Panel>

<!-- PANEL 2 : OTP + PASSWORD -->

<asp:Panel ID="pnlReset" runat="server" Visible="false">

<asp:HiddenField ID="hfExpiry" runat="server" />

<asp:Label ID="lblTimer" runat="server" ForeColor="Red" CssClass="timer"></asp:Label>

OTP
<asp:TextBox ID="txtOTP" runat="server" CssClass="textbox"></asp:TextBox>

New Password
<asp:TextBox ID="txtNewPass" runat="server"
TextMode="Password"
CssClass="textbox"></asp:TextBox>

Confirm Password
<asp:TextBox ID="txtConfirmPass" runat="server"
TextMode="Password"
CssClass="textbox"></asp:TextBox>

<asp:Button ID="btnReset" runat="server"
Text="Reset Password"
CssClass="btnMain"
OnClick="btnReset_Click" />

<asp:Button ID="btnResendOTP" runat="server"
Text="Resend OTP"
Enabled="false"
CssClass="btnSecondary"
OnClick="btnResendOTP_Click" />

</asp:Panel>

<br />

<asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

</div>

<script>

var timerInterval;

function startTimer(){

clearInterval(timerInterval);

var expiry=document.getElementById('<%= hfExpiry.ClientID %>').value;
var expireTime=new Date(expiry).getTime();

timerInterval=setInterval(function(){

var now=new Date().getTime();
var distance=expireTime-now;

if(distance<=0){

clearInterval(timerInterval);

document.getElementById('<%= lblTimer.ClientID %>').innerHTML=
"⏰ OTP expired. You can resend.";

document.getElementById('<%= btnResendOTP.ClientID %>').disabled=false;

return;

}

var minutes=Math.floor(distance/(1000*60));
var seconds=Math.floor((distance%(1000*60))/1000);

document.getElementById('<%= lblTimer.ClientID %>').innerHTML=
"OTP expires in "+minutes+"m "+seconds+"s";

},1000);

}

</script>

</form>
</body>
</html>
