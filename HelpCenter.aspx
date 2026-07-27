<%@ Page Language="C#" AutoEventWireup="true" CodeFile="HelpCenter.aspx.cs" Inherits="HelpCenter" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Help Center</title>

    <style>
        body {
            font-family: Arial;
            background: #f5f5f5;
            margin: 0;
            padding: 0;
        }

        .container {
            width: 90%;
            max-width: 700px;
            margin: auto;
            padding-top: 20px;
        }

        /* Search Bar */
        .search-box input {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            border: 1px solid #777;
            border-radius: 6px;
        }

        /* FAQ Section */
        .faq-item {
            background: white;
            padding: 15px;
            margin-top: 10px;
            border-radius: 6px;
            cursor: pointer;
            border: 1px solid #ddd;
        }

        .faq-answer {
            display: none;
            padding: 10px;
            background: #f0f0f0;
            border-left: 3px solid #007bff;
            margin-top: 5px;
        }

        /* Buttons */
        .btn {
            width: 100%;
            padding: 12px;
            margin-top: 12px;
            border: none;
            background: #007bff;
            color: white;
            border-radius: 6px;
            font-size: 17px;
            cursor: pointer;
        }

        .btn-red {
            background: #d9534f;
        }

        .section-title {
            margin-top: 30px;
            font-size: 22px;
            font-weight: bold;
        }
    </style>

    <script>
        function toggleFAQ(id) {
            var ans = document.getElementById(id);
            ans.style.display = ans.style.display === "block" ? "none" : "block";
        }
    </script>
</head>

<body>
<form id="form1" runat="server">

    <div class="container">

        <h2>Help Center</h2>

        <!-- SEARCH -->
        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" Placeholder="Search your issue..." />
        </div>

        <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" />

        <div class="section-title">Frequently Asked Questions</div>

        <!-- FAQ 1 -->
        <div class="faq-item" onclick="toggleFAQ('ans1')">
            How to place an order?
        </div>
        <div id="ans1" class="faq-answer">
            Go to the medicine list, select a product → click "Order" → complete details.
        </div>

        <!-- FAQ 2 -->
        <div class="faq-item" onclick="toggleFAQ('ans2')">
            How to cancel an order?
        </div>
        <div id="ans2" class="faq-answer">
            Go to My Orders → Select order → Click Cancel.
        </div>

        <!-- FAQ 3 -->
        <div class="faq-item" onclick="toggleFAQ('ans3')">
            How to change my password?
        </div>
        <div id="ans3" class="faq-answer">
            Open sidebar → tap "Change Password".
        </div>

        <!-- CONTACT OPTIONS -->
        <div class="section-title">Contact Support</div>

        <button type="button" class="btn" onclick="window.location='tel:+910000000000'">
            📞 Call Support
        </button>

        <button type="button" class="btn" onclick="window.location='mailto:support@medicalstore.com'">
            📧 Email Support
        </button>

        <button type="button" class="btn" onclick="alert('Chat system will be added soon!')">
            💬 Live Chat
        </button>

        <button type="button" class="btn btn-red" onclick="window.location='ReportIssue.aspx'">
            ⚠ Report an Issue
        </button>

        <button type="button" class="btn" onclick="window.location='UserHome.aspx'">
            ⬅ Back to Home
        </button>

    </div>

</form>
</body>
</html>
