<%@ Page Language="C#" AutoEventWireup="true" CodeFile="AdminDashboard.aspx.cs" Inherits="AdminDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
<title>Admin Dashboard</title>

<style>
body { margin:0; font-family: Arial; background:#f4f6f9; }

/* Sidebar */
.sidebar {
    width:220px;
    height:100vh;
    background:#1f2a38;
    position:fixed;
    color:white;
    padding-top:20px;
    padding-bottom: 20px;
    box-sizing: border-box; 
    overflow-y: auto;
}

.sidebar::-webkit-scrollbar {
    width: 6px;
}

.sidebar::-webkit-scrollbar-thumb {
    background: #888;
    border-radius: 5px;
}
.sidebar h2 {
    color: #ffffff;
    text-align: center;
    margin-bottom: 20px;
    letter-spacing: 1px;
}

.sidebar a {
    display:block;
    color:white;
    padding:12px 20px;
    text-decoration:none;
    line-height: 20px;
}
.sidebar a:hover { background:#34495e; }
/* sidebar Card  */
.sidebar-card {
    background: #2f3e4e;   
    margin-bottom: 15px;
    border-radius: 12px;
    padding: 12px;
    box-shadow: 0px 2px 6px rgba(0,0,0,0.3);
}
.sidebar-card-title {
    color: #4fc3f7;   
    font-weight: bold;
    margin-bottom: 10px;
    font-size: 15px;
}
.sidebar-card a {
    display: block;
    padding: 8px 10px;
    color: #e0e0e0;   
    text-decoration: none;
    border-radius: 6px;
    font-size: 14px;
    transition: 0.3s;
}
.sidebar-card a:hover {
    background: #4fc3f7;
    color: #000;
}
.sidebar-card a.active {
    background: #00c853;
    color: white;
}
/* Main */
.main { margin-left:220px; padding:20px; }

/* Topbar */
.topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;   /* vertical center */
    background: white;
    padding: 15px 20px;
    border-radius: 10px;
    margin-bottom: 20px;
}

/* Right side container */
.topbar-right {
    display: flex;
    align-items: center;
    gap: 15px; /* space between profile & logout */
}

/* Logout button styling */
.topbar-right input[type="submit"] {
    background-color: #ff4d4d;
    color: white;
    border: none;
    padding: 8px 15px;
    border-radius: 6px;
    cursor: pointer;
    font-weight: 500;
}

.topbar-right input[type="submit"]:hover {
    background-color: #e60000;
}

/* Profile image */
#imgProfile {
    border-radius: 50%;
    border: 2px solid #ddd;
    cursor: pointer;
    transition: 0.3s;
}

#imgProfile:hover {
    transform: scale(1.1);
    border-color: #007bff;
}

/* Cards */
.cards {
    display:grid;
    grid-template-columns: repeat(4, 1fr);
    gap:20px;
}

.card {
    background:white;
    padding:20px;
    border-radius:10px;
    text-align:center;
    box-shadow:0 2px 8px rgba(0,0,0,0.1);
    cursor:pointer;
}

.card:hover { transform:scale(1.05); }

.number { font-size:26px; font-weight:bold; }

/* Alerts */
.alert {
    background:#ffe6e6;
    padding:10px;
    border-radius:5px;
    margin-bottom:15px;
    color:#c0392b;
}

/* Graph Container */
.graph {
    margin-top: 25px;
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

/* Title */
.graph h3 {
    margin-bottom: 15px;
    color: #333;
}

/* Each Row */
.bar-row {
    margin-bottom: 12px;
}

/* Label (Date) */
.bar-label {
    font-size: 13px;
    color: #555;
    margin-bottom: 3px;
}

/* Bar Background */
.bar-container {
    width: 100%;
    background: #ecf0f1;
    border-radius: 20px;
    overflow: hidden;
}

/* Actual Bar */
.bar {
    height: 22px;
    background: linear-gradient(90deg, #3498db, #2ecc71);
    border-radius: 20px;
    text-align: right;
    color: white;
    font-size: 12px;
    padding-right: 8px;
    line-height: 22px;
    transition: width 0.5s ease-in-out;
}

/* Hover Effect */
.bar:hover {
    opacity: 0.9;
    transform: scale(1.01);
}


</style>

</head>

<body>

<form runat="server">

<!-- Sidebar -->
<div class="sidebar">

    <h2>Admin</h2>
    <!-- Card 0 -->
        <div class="sidebar-card">
            <div class="sidebar-card-title">🏠 Dashboard</div>
            <a href="AdminDashboard.aspx">Dashboard</a>
        </div>
    <!-- 📦 Card 1 -->
    <div class="sidebar-card">
        <div class="sidebar-card-title">💊 Medicine Management</div>

        <a href="MainCategory.aspx">Main Category</a>
        <a href="SubCategory.aspx">Sub Category</a>
        <a href="Medicines.aspx">Medicines</a>
        <a href="ManageMedicineImages.aspx">Manage Images</a>
        <a href="StockManagement.aspx">Stock Management</a>
    </div>

    <!-- 📦 Card 2 -->
    <div class="sidebar-card">
        <div class="sidebar-card-title">📦 Orders Management</div>

        <a href="Orders.aspx">Orders</a>
        <a href="ConfirmedOrders.aspx">Confirm Order</a>
        <a href="ManageReturnOrders.aspx">Return Orders</a>
        <a href="ManagePayments.aspx">Manage Payments</a>
    </div>

    <!-- 📦 Card 3 -->
    <div class="sidebar-card">
        <div class="sidebar-card-title">📊 Reports & Others</div>

        <a href="SalesReport.aspx">Sales Report</a>
        <a href="AdminMisuseReport.aspx">Misuse Medicine Report</a>
        <a href="ManageUser.aspx">Manage Users</a>
    </div>

</div>

<!-- Main -->
<div class="main">

<!-- Topbar -->
<div class="topbar">
    
    <!-- Left -->
    <div>Welcome Admin 👋</div>

    <!-- Right -->
    <div class="topbar-right">
        <asp:ImageButton ID="imgProfile" runat="server"
            ImageUrl="~/ExtraImages/account.png"
            Width="40px"
            OnClick="imgProfile_Click" />

        <asp:Button ID="btnLogout" runat="server"
            Text="Logout"
            OnClick="btnLogout_Click" />
    </div>

</div>

<!-- Alerts -->
<asp:Panel ID="pnlAlert" runat="server" Visible="false" CssClass="alert">
    🔔 <asp:Label ID="lblAlert" runat="server"></asp:Label>
</asp:Panel>

<h2>Dashboard Overview</h2>

<div class="cards">

<div class="card">
Total Orders
<div class="number"><asp:Label ID="lblOrders" runat="server" /></div>
</div>

<div class="card">
Pending Orders
<div class="number"><asp:Label ID="lblPending" runat="server" /></div>
</div>

<div class="card">
Delivered Orders
<div class="number"><asp:Label ID="lblDelivered" runat="server" /></div>
</div>

<div class="card">
Revenue
<div class="number">₹ <asp:Label ID="lblRevenue" runat="server" /></div>
</div>

<div class="card">
Users
<div class="number"><asp:Label ID="lblUsers" runat="server" /></div>
</div>

<div class="card">
Medicines
<div class="number"><asp:Label ID="lblMedicines" runat="server" /></div>
</div>

<div class="card" onclick="location.href='StockManagement.aspx'">
Low Stock 🔴
<div class="number"><asp:Label ID="lblLowStock" runat="server" /></div>
</div>

<div class="card" onclick="location.href='ManageReturnOrders.aspx'">
Pending Return Order🔁 
<div class="number"><asp:Label ID="lblReturnTotal" runat="server" /></div>
</div>

</div>

<!-- Simple Graph -->
<div class="graph">

<h3>📊 Sales Analytics</h3>

From:
<asp:TextBox ID="txtFrom" runat="server" TextMode="Date"></asp:TextBox>

To:
<asp:TextBox ID="txtTo" runat="server" TextMode="Date"></asp:TextBox>

<asp:Button ID="btnFilterGraph" runat="server" Text="Show Graph"
    OnClick="btnFilterGraph_Click" />

<br /><br />
<asp:Repeater ID="rptGraph" runat="server">
    <ItemTemplate>

        <div class="bar-row">
            <div class="bar-label">
                <%# Eval("Date") %> - ₹ <%# Eval("Total") %>
            </div>

            <div class="bar-container">
                <div class="bar" style='<%# "width:" + Eval("Percent") + "%;" %>'>
                <%# Eval("Total") %>
            </div>
            </div>
        </div>

    </ItemTemplate>
</asp:Repeater>

</div>
    
    <!-- Profile Box -->
    <asp:Panel ID="pnlProfile" runat="server" Visible="false"
        Style="position:absolute; right:0; top:100px; width:250px;
        background:#fff; border:1px solid #ccc; padding:15px;
        box-shadow:0 0 10px #aaa; border-radius:10px;">

        <h4>👤 Admin Profile</h4>

        Name:
        <asp:TextBox ID="txtName" runat="server"></asp:TextBox><br /><br />

        Email:
        <asp:TextBox ID="txtEmail" runat="server" ReadOnly="true"></asp:TextBox><br /><br />

        Password:
        <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox><br /><br />
        <span id="eyeIcon" onclick="togglePassword()"
        style="position:absolute; right:15px; top:66%; transform:translateY(-50%);
        cursor:pointer; font-size:16px;">
        👁️
    </span>
        <asp:Button ID="btnUpdate" runat="server" Text="Update"
            OnClick="btnUpdate_Click" />

        <br /><br />
        <asp:Label ID="lblProfileMsg" runat="server"></asp:Label>

    </asp:Panel>

</div>
<script>
function togglePassword() {
    var txt = document.getElementById('<%= txtPassword.ClientID %>');
    var icon = document.getElementById("eyeIcon");

    if (txt.type === "password") {
        txt.type = "text";
        icon.innerHTML = "🙈";
    } else {
        txt.type = "password";
        icon.innerHTML = "👁️";
    }
}
</script>
</form>
</body>
</html>