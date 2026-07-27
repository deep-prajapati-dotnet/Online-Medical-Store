<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserHome.aspx.cs" Inherits="UserHome" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Home - Medical Store</title>
    <!-- Google Font for Better Look -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    
    <style>
        /* General Reset */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f4f7f6;
            color: #333;
        }

        /* ==================== TOP HEADER / NAVBAR ==================== */
        .top-nav {
            background-color: #ffffff;
            padding: 15px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .nav-left {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .nav-left h2 {
            color: #0d6efd;
            font-size: 24px;
            font-weight: 700;
        }

        .nav-center {
            display: flex;
            align-items: center;
            gap: 10px;
            background: #f8f9fa;
            padding: 5px 10px;
            border-radius: 8px;
        }

        .nav-right {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        /* Nav Icons Styling */
        .icon-btn {
            cursor: pointer;
            position: relative;
            transition: transform 0.2s;
        }
        .icon-btn:hover { transform: scale(1.1); }
        .icon-btn img { width: 28px; height: 28px; object-fit: contain; }

        /* Cart Badge */
        .cart-badge {
            position: absolute;
            top: -8px;
            right: -8px;
            background-color: red;
            color: white;
            border-radius: 50%;
            padding: 2px 6px;
            font-size: 11px;
            font-weight: bold;
        }

        /* Input Styling */
        input[type="text"] {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            outline: none;
            width: 300px;
        }
        
        /* Buttons Styling */
        .btn-primary {
            background-color: #0d6efd;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
            transition: background 0.3s;
        }
        .btn-primary:hover { background-color: #0b5ed7; }

        .btn-secondary {
            background-color: #6c757d;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 500;
        }

        /* ==================== SIDEBARS ==================== */
        /* Account Sidebar */
        #sidebar {
            height: 100%;
            width: 0;
            position: fixed;
            top: 0;
            right: 0;
            background: linear-gradient(180deg, #2c3e50, #000);
            overflow-x: hidden;
            transition: 0.4s;
            padding-top: 60px;
            z-index: 9999;
            color: white;
            text-align: center;
        }

        .close-btn {
            position: absolute;
            top: 20px;
            right: 25px;
            font-size: 36px;
            color: white;
            text-decoration: none;
        }

        .profile-circle {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: #0d6efd;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            font-weight: bold;
            margin: 0 auto 15px auto;
            border: 3px solid #fff;
        }

        .sidebar-menu a {
            display: block;
            color: #ddd;
            padding: 12px 20px;
            text-decoration: none;
            transition: 0.3s;
            border-bottom: 1px solid #444;
        }
        .sidebar-menu a:hover {
            background-color: #3e5570;
            color: white;
        }

        /* Category Sidebar */
        #categorySidebar {
            height: 100%;
            width: 0;
            position: fixed;
            top: 0;
            left: 0;
            background-color: #ffffff;
            overflow-x: hidden;
            transition: 0.4s;
            padding-top: 60px;
            z-index: 9999;
            box-shadow: 2px 0 10px rgba(0,0,0,0.1);
        }
        
        #categorySidebar h3 {
            padding-left: 20px;
            color: #333;
            margin-bottom: 20px;
        }

        #categorySidebar .close-btn { color: #333; }

        .cat-content { padding: 0 20px; }
        .cat-label { font-weight: 600; margin-bottom: 5px; display: block; color: #555; }
        
        select {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        /* ==================== MEDICINE GRID ==================== */
        .medicine-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
            gap: 25px;
            padding: 30px;
            max-width: 1400px;
            margin: 0 auto;
        }

        .medicine-card {
            background: #fff;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
            transition: transform 0.3s, box-shadow 0.3s;
            border: 1px solid #eee;
            display: flex;
            flex-direction: column;
        }

        .medicine-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
        }

        .med-img {
            background: #f8f9fa;
            height: 160px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 10px;
        }
        .med-img img {
            max-width: 100%;
            max-height: 100%;
            object-fit: contain;
        }

        .med-info {
            padding: 15px;
            text-align: center;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .med-name {
            font-size: 16px;
            font-weight: 600;
            color: #222;
            margin-bottom: 5px;
        }

        .med-category {
            font-size: 12px;
            color: #777;
            margin-bottom: 5px;
        }

        .prescription {
            font-size: 12px;
            color: #d9534f;
            font-weight: 500;
            margin-bottom: 5px;
        }

        .price {
            font-size: 18px;
            font-weight: 700;
            color: #198754;
            margin: 10px 0;
        }

        .rating {
            color: #ffc107;
            margin-bottom: 10px;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            justify-content: center;
            margin-top: auto;
            padding-top: 10px;
        }

        .btn-order, .btn-cart, .btn-view {
            padding: 8px 12px;
            border-radius: 5px;
            text-decoration: none;
            font-size: 12px;
            font-weight: 500;
            border: none;
            cursor: pointer;
            flex: 1;
        }

        .btn-order { background-color: #0d6efd; color: white; }
        .btn-cart { background-color: #198754; color: white; }
        .btn-view { background-color: #e9ecef; color: #333; margin-top: 10px; display: block; width: 100%; }

        /* ==================== FOOTER ==================== */
        .footer {
            background: #1a252f;
            color: #fff;
            padding: 50px 30px 20px;
            margin-top: 50px;
            font-family: 'Poppins', sans-serif;
        }

        .footer-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .footer-col h3 {
            color: #2caaff;
            margin-bottom: 20px;
            font-size: 18px;
            border-bottom: 2px solid #2caaff;
            display: inline-block;
            padding-bottom: 5px;
        }

        .footer-col p, .footer-col a {
            color: #bdc3c7;
            font-size: 14px;
            line-height: 1.8;
            text-decoration: none;
            display: block;
        }
        .footer-col a:hover { color: #fff; }

        .social-icons a {
            display: inline-block;
            margin-right: 10px;
        }
        .social-icons img {
            width: 30px;
            height: 30px;
            transition: transform 0.2s;
        }
        .social-icons img:hover { transform: scale(1.2); }

        .footer-bottom {
            text-align: center;
            border-top: 1px solid #34495e;
            margin-top: 40px;
            padding-top: 20px;
            font-size: 13px;
            color: #95a5a6;
        }

        .payment-img img {
            width: 80px;
            height: 80px;
            margin-right: 10px;
            background: white;
            padding: 5px;
            border-radius: 5px;
        }
       
        /* Responsive Fixes */
        @media (max-width: 768px) {
            .top-nav { flex-direction: column; gap: 15px; }
            .nav-center { width: 100%; }
            input[type="text"] { width: 100%; }
            .nav-right { width: 100%; justify-content: center; }
        }
      /* MAIN CATEGORY */
.main-cat {
    padding: 12px 15px;
    background: #f8f9fa;
    margin-bottom: 8px;
    cursor: pointer;
    font-weight: 600;
    border-radius: 8px;
    border: 1px solid #e0e0e0;
    transition: all 0.3s ease;
    position: relative;
}

/* Hover effect */
.main-cat:hover {
    background: #e7f1ff;
    border-color: #0d6efd;
    color: #0d6efd;
}

/* Active (optional use later) */
.main-cat.active {
    background: #0d6efd;
    color: #fff;
}

/* Arrow indicator */
.main-cat::after {
    content: "▸";
    position: absolute;
    right: 15px;
    transition: transform 0.3s;
}

/* When open */
.main-cat.open::after {
    transform: rotate(90deg);
}


/* SUB CATEGORY CONTAINER */
.sub-cat {
    padding-left: 10px;
    margin-bottom: 10px;
    border-left: 2px solid #e0e0e0;
}

/* SUB ITEM */
.sub-item {
    margin: 4px 0;
}

/* SUB LINK */
.sub-item a {
    padding: 8px 12px;
    text-decoration: none;
    color: #555;
    display: block;
    border-radius: 6px;
    font-size: 14px;
    transition: all 0.2s ease;
}

/* Hover */
.sub-item a:hover {
    background: #e7f1ff;
    color: #0d6efd;
    padding-left: 16px;
}

/* Active subcategory */
.sub-item a.active {
    background: #0d6efd;
    color: #fff;
}
    </style>
</head>
<body>

<form id="form1" runat="server">

    <!-- ==================== TOP NAVIGATION ==================== -->
    <div class="top-nav">
        
        <!-- Left: Logo -->
        <div class="nav-left">
            <h2>AlphaStore</h2>
        </div>

        <!-- Center: Search -->
        <div class="nav-center">
            <asp:TextBox ID="txtSearch" runat="server" Placeholder="Search medicine..."></asp:TextBox>
            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="btn-primary" />
            <asp:Button ID="btnAll" runat="server" Text="Show All" OnClick="btnAll_Click" CssClass="btn-secondary" />
        </div>

        <!-- Right: Icons -->
        <div class="nav-right">
            
            <!-- Categories -->
            <div class="icon-btn" onclick="openCategorySidebar()" title="Categories">
                <img src="https://cdn-icons-png.flaticon.com/512/1828/1828859.png" width="24" />
            </div>

            <!-- My Orders -->
            <div class="icon-btn">
                <asp:ImageButton ID="imgMyOrders" runat="server" 
                    ImageUrl="https://cdn-icons-png.flaticon.com/512/2961/2961948.png" 
                    Width="24px" ToolTip="My Orders" OnClick="imgMyOrders_Click" />
            </div>

            <!-- Cart -->
            <div class="icon-btn">
                <asp:LinkButton ID="lnkCart" runat="server" PostBackUrl="~/Cart.aspx" CssClass="cart-icon-wrapper">
                    <img src="https://cdn-icons-png.flaticon.com/512/1170/1170678.png" width="26" />
                    <asp:Label ID="lblCartCount" runat="server" CssClass="cart-badge"></asp:Label>
                </asp:LinkButton>
            </div>

            <!-- Account -->
            <div class="icon-btn" onclick="openSidebar()" title="My Account">
                <img src="https://cdn-icons-png.flaticon.com/512/1077/1077114.png" width="26" />
            </div>

        </div>
    </div>

    <!-- Error Message -->
    <div style="text-align:center; margin-top:20px;">
        <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>
    </div>

    <!-- ==================== ACCOUNT SIDEBAR ==================== -->
    <div id="sidebar">
        <a href="javascript:void(0)" class="close-btn" onclick="closeSidebar()">&times;</a>
        
        <div class="profile-circle">
            <asp:Label ID="lblInitials" runat="server"></asp:Label>
        </div>

        <h3><asp:Label ID="lblUserName" runat="server"></asp:Label></h3>
        <p style="font-size:14px; opacity:0.8;"><asp:Label ID="lblUserEmail" runat="server"></asp:Label></p>

        <div class="sidebar-menu" style="margin-top:30px; text-align:left;">
            <a href="MyOrders.aspx">📦 My Orders</a>
            <a href="ReturnHistory.aspx">↩️ Return History</a>
            <a href="Cart.aspx">🛒 My Cart</a>
            <a href="EditAddress.aspx">📍 Edit Address</a>
            <a href="ChangePassword.aspx">🔒 Change Password</a>
            <a href="HelpCenter.aspx">❓ Help Center</a>
        </div>

        <asp:Button ID="Button1" runat="server" Text="Logout" OnClick="btnLogout_Click"
            Style="margin-top:30px; width:80%; background:#d9534f; color:white; border:none; padding:12px; border-radius:30px; cursor:pointer; font-weight:bold;" />
    </div>

    <!-- ==================== CATEGORY SIDEBAR ==================== -->
    <div id="categorySidebar">
        <a href="javascript:void(0)" class="close-btn" onclick="closeCategorySidebar()">&times;</a>
        <h3>Filter by Category</h3>
        
        <div class="cat-content">

    <asp:Repeater ID="rptMainCategory" runat="server" 
    OnItemDataBound="rptMainCategory_ItemDataBound">
        <ItemTemplate>

            <!-- Main Category -->
            <div class="main-cat" onclick="toggleSub(this)">
                <%# Eval("MainCategoryName") %>
            </div>

            <!-- SubCategory Container -->
            <div class="sub-cat" style="display:none;">
                <asp:Repeater ID="rptSubCategory" runat="server" OnItemCommand="rptSubCategory_ItemCommand">
                    <ItemTemplate>
                        <div class="sub-item">
                            <asp:LinkButton ID="lnkSub"
                                runat="server"
                                Text='<%# Eval("SubCategoryName") %>'
                                CommandArgument='<%# Eval("SubCategoryID") %>'
                                CommandName="SelectSub" />
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

        </ItemTemplate>
    </asp:Repeater>

</div>
    </div>

    <!-- ==================== MEDICINE CARDS ==================== -->
    <div class="medicine-container">
        <asp:Repeater ID="rptMedicines" runat="server" OnItemDataBound="rptMedicines_ItemDataBound">
            <ItemTemplate>
                <div class="medicine-card">
                    <div class="med-img">
                        <asp:Image ID="imgMed" runat="server" ImageUrl='<%# Eval("ImagePath") %>' />
                    </div>
                    <div class="med-info">
                        <div>
                            <h3 class="med-name"><%# Eval("MedicineName") %></h3>
                            <p class="med-category"><%# Eval("MainCategoryName") %> → <%# Eval("SubCategoryName") %></p>
                            <p class="prescription">
                                Prescription: <%# Eval("IsPrescriptionRequired").ToString().Trim().ToLower() == "yes" ? "Required" : "Not Required" %>
                            </p>
                        </div>
                        
                        <div class="rating">
                            <asp:Image ID="imgStar1" runat="server" Width="14" />
                            <asp:Image ID="imgStar2" runat="server" Width="14" />
                            <asp:Image ID="imgStar3" runat="server" Width="14" />
                            <asp:Image ID="imgStar4" runat="server" Width="14" />
                            <asp:Image ID="imgStar5" runat="server" Width="14" />
                            <asp:Label ID="lblRating" runat="server" Text='<%# Eval("Rating","{0:0.0}") %>'></asp:Label>
                        </div>

                        <p class="price">₹<%# Eval("Price") %></p>

                        <div class="action-buttons">
                            <asp:HyperLink runat="server" Text="Order" CssClass="btn-order"
                                NavigateUrl='<%# "PlaceOrder.aspx?mid=" + Eval("MedicineID") %>' />
                            <asp:Button ID="btnAddToCart" runat="server" Text="Add Cart"
                                CommandArgument='<%# Eval("MedicineID") %>' OnCommand="AddToCart_Command" CssClass="btn-cart" />
                        </div>
                        
                        <asp:HyperLink ID="hlView" runat="server"
                            NavigateUrl='<%# "ViewDetails.aspx?mid=" + Eval("MedicineID") %>'
                            Text="View Details" CssClass="btn-view" />
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    

    <!-- ==================== FOOTER ==================== -->
    <div class="footer">
        <div class="footer-grid">
            
            <!-- Contact -->
            <div class="footer-col">
                <h3>Contact Us</h3>
                <p>📍 KHERALU, GUJARAT</p>
                <p>📞 +91 99098 87221</p>
                <p>✉️ support@alphastore.com</p>
            </div>

            <!-- About -->
            <div class="footer-col">
                <h3>About Us</h3>
                <p>We provide 100% genuine medicines with fast delivery and 24x7 customer support. Your health is our priority.</p>
            </div>

            <!-- Quick Links -->
            <div class="footer-col">
                <h3>Quick Links</h3>
                <a href="PrivacyPolicy.aspx">Privacy Policy</a>
                <a href="TermsAndConditions.aspx">Terms & Conditions</a>
                <a href="ReturnRefundPolicy.aspx">Return & Refund</a>
                <a href="PrescriptionRules.aspx">Prescription Rules</a>
                <a href="DeliveryInformation.aspx">Delivery Info</a>
            </div>

            <!-- Categories -->
            <div class="footer-col">
                <h3>Categories</h3>
                <p>Allopathic</p>
                <p>Aayurvedic</p>
                <p>Sport Injury</p>
                <p>Personal Care&Wellness</p>
            </div>

            <!-- Payment -->
            <div class="footer-col">
                <h3>Payment Methods</h3>
                <div class="payment-img">
                    <img src="ExtraImages/codpng.png" alt="COD" />
                    <img src="ExtraImages/upipng.png" alt="UPI" />
                </div>
                
            </div>

        </div>

        <div class="footer-bottom">
            <div class="social-icons">
                <a href="#"><img src="https://cdn-icons-png.flaticon.com/512/733/733547.png" /></a>
                <a href="#"><img src="https://cdn-icons-png.flaticon.com/512/2111/2111463.png" /></a>
                <a href="#"><img src="https://cdn-icons-png.flaticon.com/512/733/733579.png" /></a>
                <a href="#"><img src="https://cdn-icons-png.flaticon.com/512/733/733585.png" /></a>
            </div>
            <p>© 2026 AlphaStore — All Rights Reserved</p>
        </div>
    </div>

</form>

<script>
    // Sidebar Functions
    function openSidebar() {
        document.getElementById("sidebar").style.width = "280px";
    }
    function closeSidebar() {
        document.getElementById("sidebar").style.width = "0";
    }

    function openCategorySidebar() {
        document.getElementById("categorySidebar").style.width = "280px";
    }
    function closeCategorySidebar() {
        document.getElementById("categorySidebar").style.width = "0";
    }
</script>
<script>
    window.onload = function () {
        if (sessionStorage.getItem("sidebar") === "open") {
            document.getElementById("categorySidebar").style.width = "280px";
        }
    };
</script>
<script>
function toggleSub(element) {
    let sub = element.nextElementSibling;

    if (sub.style.display === "none") {
        sub.style.display = "block";
    } else {
        sub.style.display = "none";
    }
}
</script>
</body>
</html>