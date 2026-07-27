<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OnlinePayment.aspx.cs" Inherits="OnlinePayment" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Online Payment</title>

<style>

body{
    font-family:Arial;
    background:#f4f6f9;
    margin:0;
}

.mainBox{
    width:900px;
    margin:auto;
    margin-top:40px;
    background:white;
    border-radius:10px;
    box-shadow:0 0 15px #ccc;
    display:flex;
}

.leftBox{
    width:45%;
    padding:25px;
    text-align:center;
    border-right:1px solid #eee;
}

.rightBox{
    width:55%;
    padding:25px;
}

.amount{
    font-size:22px;
    font-weight:bold;
    color:#2c3e50;
}

.timer{
    color:red;
    font-weight:bold;
    margin-top:10px;
}

.apps img{
    width:45px;
    margin:5px;
}

.instructions{
    font-size:15px;
    line-height:28px;
}

.btnPay{
    margin-top:25px;
    padding:12px 30px;
    font-size:16px;
    background:#27ae60;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
}

.btnPay:hover{
    background:#1e8449;
}

.title{
    text-align:center;
    margin-bottom:10px;
}

</style>


<script>

var timeLeft = 120;

function startTimer(){

var timer=setInterval(function(){

var min=Math.floor(timeLeft/60);
var sec=timeLeft%60;

document.getElementById("timer").innerHTML=
"QR Expires In : "+min+":"+(sec<10?"0"+sec:sec);

timeLeft--;

if(timeLeft<0){

clearInterval(timer);

document.getElementById("timer").innerHTML="❌ QR Code Expired";

document.getElementById("imgQR").style.opacity="0.3";

document.getElementById("btnContinue").disabled=true;

}

},1000);

}

window.onload=startTimer;

</script>

</head>

<body>

<form id="form1" runat="server">

<h2 class="title">Secure UPI Payment</h2>

<div class="mainBox">

<!-- LEFT SIDE -->
<div class="leftBox">

<div class="amount">
Amount : ₹ <asp:Label ID="lblAmount" runat="server"></asp:Label>
</div>

<br>

<asp:Image ID="imgQR" runat="server" Width="220" Height="220" />

<div id="timer" class="timer"></div>

<br>

<div class="apps">

<img src="ExtraImages/Gpay_icon.png">

<img src="ExtraImages/PhonePay_icon.png">

<img src="ExtraImages/Ptm_icon.png">

</div>

<asp:Label ID="lblUpiInfo" runat="server"
Font-Size="Large" ForeColor="Green"></asp:Label>

</div>


<!-- RIGHT SIDE -->
<div class="rightBox">

<h3>How to Pay</h3>

<div class="instructions">

1️⃣ Open any UPI app on your phone  
(GPay / PhonePe / Paytm)

<br><br>

2️⃣ Scan the QR Code shown on the left side.

<br><br>

3️⃣ Enter the amount and complete payment.

<br><br>

4️⃣ After successful payment click the button below.

</div>

<asp:Button
ID="btnContinue"
runat="server"
Text="Continue After Payment"
CssClass="btnPay"
OnClick="btnContinue_Click" />

</div>

</div>

</form>

</body>
</html>