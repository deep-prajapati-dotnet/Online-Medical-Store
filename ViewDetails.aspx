<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewDetails.aspx.cs" Inherits="ViewDetails" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Medicine Details
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

/* MAIN LAYOUT */
.main-box {
    display:flex;
    gap:40px;
    background:#fff;
    padding:25px;
    border-radius:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
}

/* IMAGE SLIDER */
.slider {
    width:400px;
    height:300px;
    position:relative;
    overflow:hidden;
    border-radius:12px;
}

.slider img {
    width:100%;
    height:100%;
    object-fit:cover;
}

/* SLIDER BUTTONS */
.nav {
    position:absolute;
    top:45%;
    font-size:28px;
    background:rgba(0,0,0,0.5);
    color:white;
    padding:6px 12px;
    cursor:pointer;
    border-radius:50%;
}

.left { left:10px; }
.right { right:10px; }

/* ===== DETAILS ===== */
.details {
    line-height: 1.8;
    font-family: 'Poppins', sans-serif;
}

/* TITLE */
.details h3 {
    font-size: 28px;
    color: #1f2d3d;
    font-weight: 700;
    margin-bottom: 10px;
    letter-spacing: 0.5px;
}

/* LABEL TEXT */
.details b {
    color: #555;
    font-weight: 600;
}

/* PARAGRAPH SPACING */
.details p {
    margin: 8px 0;
    color: #444;
    font-size: 15px;
}

/* ===== BUTTON BASE ===== */
.details .aspNetDisabled,
.details input[type=submit] {
    padding: 12px 22px;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    margin-right: 12px;
    margin-top: 10px;
    font-weight: 600;
    font-size: 14px;
    letter-spacing: 0.5px;
    transition: all 0.25s ease;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

/* ===== ADD TO CART ===== */
#btnAddToCart {
    background: linear-gradient(45deg, #0d6efd, #4da3ff);
    color: #fff;
}

/* ===== BUY NOW ===== */
#btnBuy {
    background: linear-gradient(45deg, #28a745, #5ddf7a);
    color: #fff;
}

/* ===== HOVER EFFECT ===== */
#btnAddToCart:hover,
#btnBuy:hover {
    transform: translateY(-3px) scale(1.02);
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
}

/* ===== ACTIVE CLICK EFFECT ===== */
#btnAddToCart:active,
#btnBuy:active {
    transform: scale(0.97);
    box-shadow: 0 3px 10px rgba(0,0,0,0.15);
}
/* REVIEW BOX */
.review-box {
    margin-top:30px;
    padding:20px;
    background:#fff;
    border-radius:12px;
    box-shadow:0 5px 20px rgba(0,0,0,0.05);
}

.review-left {
    float:left;
    width:35%;
}

.review-right {
    float:right;
    width:55%;
    border-left:1px solid #ddd;
    padding-left:20px;
}

/* RATING BAR */
.bar-bg {
    background:#eee;
    height:8px;
    width:150px;
    margin:0 10px;
}

.bar-fill {
    background:#fb641b;
    height:8px;
}

/* REVIEW LIST */
.review-item {
    border-bottom:1px solid #eee;
    padding:10px 0;
}

/* BUTTON */
.btn {
    padding:10px 20px;
    background:#0d6efd;
    color:#fff;
    border:none;
    border-radius:8px;
    cursor:pointer;
}

/* CLEAR */
.clear { clear:both; }

</style>

<script>
var index = 0;
var images;

window.onload = function () {
    images = document.getElementsByClassName("slide");
    showImage(0);
    setInterval(nextImage, 4000);
};

function showImage(i) {
    for (var j = 0; j < images.length; j++) {
        images[j].style.display = "none";
    }
    images[i].style.display = "block";
}

function nextImage() {
    index++;
    if (index >= images.length) index = 0;
    showImage(index);
}

function prevImage() {
    index--;
    if (index < 0) index = images.length - 1;
    showImage(index);
}
</script>

<h2>💊 Medicine Details</h2>

<div class="main-box">

    <!-- LEFT SIDE -->
    <div class="slider">
        <asp:Repeater ID="rptImages" runat="server">
            <ItemTemplate>
                <img src='<%# Eval("ImagePath") %>' class="slide" />
            </ItemTemplate>
        </asp:Repeater>

        <span class="nav left" onclick="prevImage()">❮</span>
        <span class="nav right" onclick="nextImage()">❯</span>
    </div>

    <!-- RIGHT SIDE -->
    <div class="details">

        <h3><asp:Label ID="lblName" runat="server" /></h3>

        <p><b>Price:</b> ₹ <asp:Label ID="lblPrice" runat="server" /></p>

        <p><b>Stock:</b> <asp:Label ID="lblStock" runat="server" /></p>

        <p><b>Description:</b><br />
            <asp:Label ID="lblDesc" runat="server" />
        </p>

        <p><b>Prescription Required:</b>
            <asp:Label ID="lblPrescription" runat="server" />
        </p>

        <br />

        <asp:Button 
            ID="btnAddToCart"
            runat="server"
            Text="Add to Cart"
            CommandArgument='<%# Eval("MedicineID") %>'
            OnCommand="AddToCart_Command" />

        <asp:Button ID="btnBuy" runat="server"
            Text="Buy Now"
            OnClick="btnBuy_Click" />

        <br /><br />

        <asp:Label ID="lblMsg" runat="server" ForeColor="Green" />

    </div>

</div>

<!-- REVIEW SECTION -->
<div class="review-box">

    <h2>⭐ Ratings & Reviews</h2>

    <!-- LEFT -->
    <div class="review-left">

        <h1>
            <asp:Label ID="lblAvgRating" runat="server" /> ★
        </h1>

        <p>
            <asp:Label ID="lblTotalReviews" runat="server" /> Reviews
        </p>

        <asp:Repeater ID="rptRatingBars" runat="server">
            <ItemTemplate>
                <div style="display:flex;align-items:center;margin:5px 0;">
                    <span style="width:30px;"><%# Eval("Star") %>★</span>
                    <div class="bar-bg">
                        <div class="bar-fill" style='width:<%# Eval("Percent") %>%'></div>
                    </div>
                    <span><%# Eval("Count") %></span>
                </div>
            </ItemTemplate>
        </asp:Repeater>

    </div>

    <!-- RIGHT -->
    <div class="review-right">

        <h3>Write a Review</h3>

        <asp:Panel ID="pnlWriteReview" runat="server" Visible="false">

            <asp:RadioButtonList ID="ratingStars" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem Value="1">1 ★</asp:ListItem>
                <asp:ListItem Value="2">2 ★</asp:ListItem>
                <asp:ListItem Value="3">3 ★</asp:ListItem>
                <asp:ListItem Value="4">4 ★</asp:ListItem>
                <asp:ListItem Value="5">5 ★</asp:ListItem>
            </asp:RadioButtonList>

            <br />

            <asp:TextBox ID="txtReview" runat="server"
                TextMode="MultiLine"
                Rows="3"
                Width="100%"
                Placeholder="Write your review..."></asp:TextBox>

            <br /><br />

            <asp:Button ID="btnSubmitReview" runat="server"
                Text="Submit Review"
                OnClick="btnSubmitReview_Click" />

        </asp:Panel>

        <asp:Label ID="lblReviewMsg" runat="server" ForeColor="Green"></asp:Label>

    </div>

    <div class="clear"></div>

</div>

<!-- REVIEW LIST -->
<asp:Panel ID="pnlReviews" runat="server" Visible="false">
    <h3>All Reviews</h3>

    <asp:Repeater ID="rptReviews" runat="server">
        <ItemTemplate>
            <div class="review-item">
                <b><%# Eval("Rating") %> ⭐</b><br />
                <%# Eval("Review") %><br />
                <small><%# Eval("RatingDate", "{0:dd MMM yyyy}") %></small>
            </div>
        </ItemTemplate>
    </asp:Repeater>
</asp:Panel>

<br />

<asp:Button ID="btnToggleReviews" runat="server"
    Text="Show Reviews"
    OnClick="btnToggleReviews_Click"
    CssClass="btn" />

</asp:Content>