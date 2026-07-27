<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <title>User Login</title>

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

/* LOGIN CARD */

.login-box{
    width:380px;
    background:white;
    padding:35px;
    border-radius:10px;
    box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.login-box h2{
    text-align:center;
    margin-bottom:25px;
    color:#333;
}

/* INPUT BOX */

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

.btnLogin{
    width:100%;
    background:#28a745;
    border:none;
    color:white;
    padding:10px;
    font-size:16px;
    border-radius:6px;
    cursor:pointer;
}

.btnLogin:hover{
    background:#218838;
}

.btnSignup{
    width:100%;
    background:#007bff;
    border:none;
    color:white;
    padding:10px;
    font-size:16px;
    border-radius:6px;
    margin-top:10px;
    cursor:pointer;
}

.btnSignup:hover{
    background:#0069d9;
}

/* FORGOT */

.forgot{
    display:block;
    text-align:center;
    margin-top:15px;
    text-decoration:none;
}

.msg{
    display:block;
    text-align:center;
    margin-top:10px;
}

</style>

</head>

<body>

<form id="form1" runat="server">

<div class="login-box">

<h2>Login to Continue</h2>

Email<br />
<asp:TextBox 
ID="txtEmail" 
runat="server"
CssClass="textbox"
Placeholder="Enter your email">
</asp:TextBox>

Password<br />
<asp:TextBox 
ID="txtPassword" 
runat="server"
CssClass="textbox"
TextMode="Password"
Placeholder="Enter password">
</asp:TextBox>

<asp:Button 
ID="btnLogin" 
runat="server" 
Text="Login"
CssClass="btnLogin"
OnClick="btnLogin_Click" />

<asp:Button 
ID="btnSignup"
runat="server"
Text="Create Account"
CssClass="btnSignup"
PostBackUrl="Register.aspx" />

<asp:HyperLink 
ID="lnkForgot" 
runat="server" 
NavigateUrl="ForgotPassword.aspx"
CssClass="forgot">
Forgot Password?
</asp:HyperLink>

<asp:Label 
ID="lblMsg" 
runat="server" 
ForeColor="Red"
CssClass="msg">
</asp:Label>

</div>

</form>

</body>
</html>