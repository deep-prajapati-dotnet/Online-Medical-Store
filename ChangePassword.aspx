<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="ChangePassword" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Change Password</title>

    <style>
        body {
            font-family: Arial;
            background: #f2f2f2;
        }

        .box {
            width: 350px;
            margin: 80px auto;
            background: white;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 0 10px #999;
        }

        .btn {
            width: 100%;
            background: #007bff;
            color: white;
            border: none;
            padding: 10px;
            cursor: pointer;
            border-radius: 5px;
        }

        .btn:hover {
            background: #0056b3;
        }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="box">
        <h2>Change Password</h2>

        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label><br /><br />

        <asp:Label Text="Old Password" runat="server" /><br />
        <asp:TextBox ID="txtOldPass" runat="server" TextMode="Password" Width="100%" /><br /><br />

        <asp:Label Text="New Password" runat="server" /><br />
        <asp:TextBox ID="txtNewPass" runat="server" TextMode="Password" Width="100%" /><br /><br />

        <asp:Label Text="Confirm Password" runat="server" /><br />
        <asp:TextBox ID="txtConfirmPass" runat="server" TextMode="Password" Width="100%" /><br /><br />

        <asp:Button ID="btnChange" runat="server" Text="Update Password"
            CssClass="btn" OnClick="btnChange_Click" /><br /><br />

        <a href="UserHome.aspx">⬅ Back to Home</a>
    </div>

</form>
</body>
</html>
