<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>AlphaStore</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">

    <style>
        body {
            margin:0;
            font-family:'Poppins', sans-serif;
            background:#f4f7fb;
        }

        
        .navbar {
            display:flex;
            justify-content:space-between;
            align-items:center;
            padding:15px 40px;
            background:white;
            box-shadow:0 2px 10px rgba(0,0,0,0.08);
            position:sticky;
            top:0;
            z-index:100;
        }

        .logo {
            font-size:24px;
            font-weight:700;
            color:#0d6efd;
        }

        .nav-btn {
            background:#0d6efd;
            color:white;
            border:none;
            padding:10px 20px;
            border-radius:5px;
            cursor:pointer;
        }

        /* HERO */
        .hero {
            display:flex;
            align-items:center;
            justify-content:space-between;
            padding:60px;
            background:linear-gradient(135deg,#e7f1ff,#ffffff);
        }

        .hero-text {
            max-width:500px;
        }

        .hero h1 {
            font-size:42px;
            margin-bottom:15px;
        }

        .hero p {
            color:#555;
            margin-bottom:20px;
        }

        .hero input {
            padding:12px;
            width:250px;
            border-radius:6px;
            border:1px solid #ccc;
        }

        .hero button {
            padding:12px 20px;
            background:#0d6efd;
            color:white;
            border:none;
            border-radius:6px;
            margin-left:10px;
            cursor:pointer;
        }

        .hero img {
            width:400px;
        }

        /* CATEGORY */
        .section {
            padding:50px;
            text-align:center;
        }

        .grid {
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(180px,1fr));
            gap:20px;
            margin-top:30px;
        }

        .card {
            background:white;
            padding:25px;
            border-radius:12px;
            cursor:pointer;
            transition:0.3s;
            box-shadow:0 5px 15px rgba(0,0,0,0.08);
        }

        .card:hover {
            transform:translateY(-8px);
            box-shadow:0 10px 25px rgba(0,0,0,0.15);
        }

        /* BANNER */
        .banner {
            margin:40px;
            padding:30px;
            background:#0d6efd;
            color:white;
            border-radius:12px;
            display:flex;
            justify-content:space-between;
            align-items:center;
        }

        /* FEATURES */
        .features {
            display:grid;
            grid-template-columns:repeat(auto-fit,minmax(200px,1fr));
            gap:20px;
        }

        .feature {
            background:white;
            padding:20px;
            border-radius:10px;
        }

        /* FOOTER */
        .footer {
            background:#1a252f;
            color:white;
            padding:30px;
            text-align:center;
            margin-top:40px;
        }
    </style>
</head>

<body>

<form runat="server">

    <!-- NAVBAR -->
    <div class="navbar">
        <div class="logo">AlphaStore</div>
        <asp:Button runat="server" Text="Login" CssClass="nav-btn" OnClick="RedirectLogin"/>
    </div>

    <!-- HERO -->
    <div class="hero">
        <div class="hero-text">
            <h1>Your Health, Our Priority</h1>
            <p>Order genuine medicines online with fast delivery.</p>

            <asp:TextBox ID="txtSearch" runat="server" placeholder="Search medicines..."></asp:TextBox>
            <asp:Button runat="server" Text="Search" OnClick="RedirectLogin" />
        </div>

        <img src="ExtraImages/bgimage.png" />
    </div>

    <!-- CATEGORY -->
    <div class="section">
        <h2>Shop by Category</h2>

        <div class="grid">
            <div class="card" onclick="goLogin()">💊 Allopathic</div>
            <div class="card" onclick="goLogin()">🌿 Ayurvedic</div>
            <div class="card" onclick="goLogin()">🧴 Personal Care</div>
            <div class="card" onclick="goLogin()">🏃 Sport Injury</div>
        </div>
    </div>

    <!-- BANNER -->
    <div class="banner">
        <h2>Flat 20% OFF on Medicines</h2>
       <asp:Button runat="server" Text="Shop Now" OnClick="RedirectLogin" CssClass="nav-btn" />
    </div>

    <!-- FEATURES -->
    <div class="section">
        <h2>Why Choose Us</h2>

        <div class="features">
            <div class="feature">✔ 100% Genuine Medicines</div>
            <div class="feature">🚚 Fast Delivery</div>
            <div class="feature">📞 24x7 Support</div>
        </div>
    </div>

    <!-- FOOTER -->
    <div class="footer">
        © 2026 AlphaStore | All Rights Reserved
    </div>

</form>
<script>
function goLogin(){
    window.location.href="Login.aspx";
}
</script>
</body>
</html>