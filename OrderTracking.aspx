<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OrderTracking.aspx.cs" Inherits="OrderTracking" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Order Tracking
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
            font-family: Arial;
            background: #f5f5f5;
        }

        .container {
            width: 600px;
            margin: auto;
            background: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #ccc;
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
        }

        .timeline {
            margin-top: 20px;
        }

        .step {
            padding: 15px;
            border-left: 4px solid #ccc;
            margin-left: 20px;
            position: relative;
            color: #999;
        }

        .step::before {
            content: '';
            width: 15px;
            height: 15px;
            background: #ccc;
            border-radius: 50%;
            position: absolute;
            left: -10px;
            top: 20px;
        }

        .active {
            border-color: green;
            color: black;
            font-weight: bold;
        }

        .active::before {
            background: green;
        }

        .cancelled {
            border-color: red !important;
            color: red !important;
            font-weight: bold;
        }

        .cancelled::before {
            background: red !important;
        }

        .status-box {
        text-align: center;
        margin-bottom: 20px;
        font-size: 15px;
        color: #555;
        background: #f8f9fa;
        padding: 10px;
        border-radius: 8px;
    }

    </style>

<div class="container">

    <h2>📦 Order Tracking</h2>

    <div class="status-box">
        <asp:Label ID="lblOrderInfo" runat="server" />
    </div>

    <div class="timeline">

        <div id="stepPlaced" runat="server" class="step">
            ✅ Order Placed
        </div>

        <div id="stepPacked" runat="server" class="step">
            📦 Packed
        </div>

        <div id="stepShipped" runat="server" class="step">
            🚚 Shipped
        </div>

        <div id="stepDelivered" runat="server" class="step">
            🎉 Delivered
        </div>

    </div>

    <br />
    <asp:Label ID="lblMsg" runat="server" ForeColor="Red" />

</div>

</asp:Content>