<%@ Page Language="C#" AutoEventWireup="true" CodeFile="PlaceOrder.aspx.cs" Inherits="PlaceOrder" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Checkout
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<style>

/* ===== TITLE ===== */
h2{
    font-size:28px;
    font-weight:700;
    color:#1f2d3d;
    margin-bottom:20px;
    letter-spacing:0.5px;
}

h3{
    color:#0d6efd;
    margin-bottom:12px;
    font-weight:600;
}

/* ===== PANELS (CARD STYLE) ===== */
#<%= pnlCartProduct.ClientID %>,
#<%= pnlProduct.ClientID %>,
#<%= pnlAddress.ClientID %>,
#<%= pnlPrescription.ClientID %>,
#<%= pnlOrderType.ClientID %>,
#<%= pnlSummary.ClientID %>,
#<%= pnlPayment.ClientID %>{
    background: linear-gradient(145deg,#ffffff,#f8fbff);
    border-radius:14px;
    padding:22px !important;
    margin-bottom:22px;
    box-shadow:0 8px 25px rgba(0,0,0,0.06);
    border:1px solid #eef2f7;
    transition:0.25s ease;
}

/* subtle hover lift */
#<%= pnlCartProduct.ClientID %>:hover,
#<%= pnlProduct.ClientID %>:hover,
#<%= pnlAddress.ClientID %>:hover,
#<%= pnlPrescription.ClientID %>:hover,
#<%= pnlOrderType.ClientID %>:hover,
#<%= pnlSummary.ClientID %>:hover,
#<%= pnlPayment.ClientID %>:hover{
    transform:translateY(-2px);
    box-shadow:0 12px 30px rgba(0,0,0,0.08);
}

/* ===== BUTTONS ===== */
input[type="submit"]{
    padding:9px 16px;
    border:none;
    border-radius:8px;
    background:linear-gradient(45deg,#0d6efd,#3aa0ff);
    color:#fff;
    font-weight:600;
    cursor:pointer;
    transition:0.2s;
    box-shadow:0 3px 8px rgba(13,110,253,0.2);
}

input[type="submit"]:hover{
    transform:translateY(-1px);
    background:linear-gradient(45deg,#0b5ed7,#2c8eff);
}

/* CONFIRM BUTTON (highlight) */
#<%= btnConfirm.ClientID %>{
    background:linear-gradient(45deg,#28a745,#34d058) !important;
    padding:13px 28px;
    font-size:16px;
    box-shadow:0 5px 12px rgba(40,167,69,0.3);
}
/* button1 BUTTON (highlight) */
#<%= Button1.ClientID %>{
    background:linear-gradient(45deg,#28a745,#34d058) !important;
    padding:11px 25px;
    font-size:16px;
    box-shadow:0 5px 12px rgba(40,167,69,0.3);
}

/* ===== INPUTS ===== */
input[type="text"],
input[type="number"],
select{
    padding:8px;
    border-radius:6px;
    border:1px solid #d6dce5;
    transition:0.2s;
    background:#fff;
}

/* focus effect */
input:focus, select:focus{
    border-color:#0d6efd;
    outline:none;
    box-shadow:0 0 0 2px rgba(13,110,253,0.15);
}

/* ===== QTY BUTTON ===== */
.qtyBtn{
    background:#0d6efd !important;
    color:white !important;
    border-radius:6px !important;
}

/* CART ITEM STYLE */
#<%= pnlCartProduct.ClientID %> div{
    transition:0.25s;
    border-radius:10px;
}

/* hover */
#<%= pnlCartProduct.ClientID %> div:hover{
    transform:translateY(-3px);
    box-shadow:0 6px 18px rgba(0,0,0,0.08);
    background:#ffffff !important;
}

/* ===== RADIO BUTTONS ===== */
input[type="radio"]{
    transform:scale(1.1);
    margin-right:5px;
}

/* ===== LABEL / TEXT ===== */
label, span{
    font-size:14px;
    color:#444;
}

/* ===== MESSAGE ===== */
#<%= lblMsg.ClientID %>{
    font-weight:500;
    margin-top:10px;
    display:block;
}

/* ===== SMALL UI POLISH ===== */
b{
    color:#2c3e50;
}

/* spacing fix */
br{
    line-height:10px;
}

/* ===== RESPONSIVE ===== */
@media (max-width:768px){
    h2{ font-size:22px; }
    h3{ font-size:16px; }
}

</style>
<h2>Checkout</h2>

<!-- CART ITEMS PANEL -->
<asp:Panel ID="pnlCartProduct" runat="server" Visible="false" BorderWidth="1" Padding="10">

    <h3>Your Cart Items</h3>
     <div style="
        display:grid;
        grid-template-columns: repeat(4, 1fr);
        gap:15px;
        margin-top:15px;">
    <asp:Repeater ID="rptCartBoxes" runat="server">
        <ItemTemplate>

            <div style="
                border:1px solid #ccc;
                padding:10px;
                border-radius:8px;
                margin-bottom:12px;
                display:flex;
                align-items:center;
                background:#fafafa;"> 

               
                <asp:Image ID="imgMed" runat="server"
                    ImageUrl='<%# Eval("ImagePath") %>' 
                    Width="80" Height="80"
                    Style="border-radius:8px; margin-right:10px;" />

                
                <div>
                    <b><%# Eval("MedicineName") %></b><br />
                    Qty: <%# Eval("Quantity") %><br />
                    Price: ₹ <%# Eval("Price") %>
                </div>

            </div>

        </ItemTemplate>
    </asp:Repeater>
</div>

</asp:Panel>

<!-- ================= STEP 1 : PRODUCT ================= -->
<asp:Panel ID="pnlProduct" runat="server" BorderWidth="1" Padding="10">
    <h3>Product</h3>

    <asp:Image ID="imgMedicine" runat="server" Width="120" /><br />

    <b>Name:</b> <asp:Label ID="lblMedicine" runat="server" /><br />
    <asp:Label ID="lblPriceText" runat="server" Text="Price: ₹ " Font-Bold="true"></asp:Label>
    <asp:Label ID="lblPrice" runat="server" /><br />
    <div style="display:flex; gap:5px; align-items:center;">
     <asp:Label ID="lblQtyTitle" runat="server" Text="Quantity:" Font-Bold="true"></asp:Label>
    <asp:Button ID="btnDec" runat="server" Text="-" OnClientClick="decQty(); return false;"
    CssClass="qtyBtn" />

    <asp:TextBox ID="txtQty" runat="server" Text="1" Width="50"
        AutoPostBack="true" OnTextChanged="txtQty_TextChanged"></asp:TextBox>

    <asp:Button ID="btnInc" runat="server" Text="+" OnClientClick="incQty(); return false;"
    CssClass="qtyBtn" />
</div>

<script>
    const qty = document.getElementById('<%= txtQty.ClientID %>');
    qty.setAttribute("type", "number");
    qty.setAttribute("min", "1");
    qty.setAttribute("step", "1");

    function incQty() {
        qty.value = parseInt(qty.value || 1) + 1;
        qty.dispatchEvent(new Event("change")); // For AutoPostBack
    }

    function decQty() {
        let v = parseInt(qty.value || 1);
        if (v > 1) {
            qty.value = v - 1;
            qty.dispatchEvent(new Event("change"));
        }
    }
</script>
    <br />
    <asp:Label ID="lblcartqty" runat="server" Text="Quantity:" Font-Bold="true"></asp:Label>
    <asp:TextBox ID="txtTotalQty" runat="server" ReadOnly="true"
             Width="80px" BackColor="#f0f0f0"></asp:TextBox><br />
    <b>Total:</b> ₹<asp:Label ID="lblItemTotal" runat="server" />
    <br /><br />

    <asp:Button ID="btnToAddress" runat="server"
        Text="Continue" OnClick="btnToAddress_Click" />
    <asp:Button ID="btnbacktocart" runat="server"
            Text="⬅ Back"
            OnClick="btnbacktocart_Click" />
</asp:Panel>

<br />

<!-- ================= STEP 2 : ADDRESS ================= -->
<asp:Panel ID="pnlAddress" runat="server" Visible="false" BorderWidth="1" Padding="10">
    <h3>Delivery Address</h3>

    <!-- VIEW MODE -->
    <asp:Panel ID="pnlAddressView" runat="server">
        <asp:Label ID="lblAddressView" runat="server" /><br /><br />

        <asp:Button ID="btnEditAddress" runat="server"
            Text="Edit Address" OnClick="btnEditAddress_Click" />

        <asp:Button ID="btnAddressContinue" runat="server"
            Text="Continue" OnClick="btnAddressContinue_Click" />
        <asp:Button ID="btnBackToProduct" runat="server"
            Text="⬅ Back"  OnClick="btnBackToProduct_Click" />
    </asp:Panel>

    <!-- EDIT MODE -->
    <asp:Panel ID="pnlAddressEdit" runat="server" Visible="false">

        Full Name<br />
        <asp:TextBox ID="txtName" runat="server" /><br /><br />

        Mobile<br />
        <asp:TextBox ID="txtMobile" runat="server" /><br /><br />

        Email<br />
        <asp:TextBox ID="txtEmail" runat="server" /><br /><br />

        District<br />
        <asp:TextBox ID="txtDistrict" runat="server" /><br /><br />

        Taluka<br />
        <asp:TextBox ID="txtTaluka" runat="server" /><br /><br />

        City / Village<br />
        <asp:TextBox ID="txtCity" runat="server" /><br /><br />

        Pincode<br />
        <asp:TextBox ID="txtPincode" runat="server" /><br /><br />

        <asp:Button ID="btnUpdateAddress" runat="server"
            Text="Update Address" OnClick="btnUpdateAddress_Click" />
        <br /><br />
        <asp:Label ID="lblAddressMsg" runat="server" ForeColor="Green" />
    </asp:Panel>
</asp:Panel>

<br />

<!-- ================= STEP 3 : PRESCRIPTION ================= -->
<asp:Panel ID="pnlPrescription" runat="server" Visible="false"
    BorderWidth="1" Padding="10">
    <h3>Prescription Required</h3>

    <asp:DropDownList ID="ddlType" runat="server">
        <asp:ListItem>Doctor Slip</asp:ListItem>
        <asp:ListItem>Hospital</asp:ListItem>
        <asp:ListItem>Emergency</asp:ListItem>
    </asp:DropDownList><br /><br />

    <asp:FileUpload ID="fuPrescription" runat="server" /><br /><br />

    <asp:Button ID="btnUpload" runat="server"
        Text="Upload Prescription" OnClick="btnUpload_Click" />

    <asp:Label ID="lblUploadMsg" runat="server" /><br /><br />

    <asp:Button ID="btnToSummary" runat="server"
        Text="Continue" OnClick="btnToSummary_Click" />
    <asp:Button ID="btnBackToAddress" runat="server"
    Text="⬅ Back"  OnClick="btnBackToAddress_Click" />
</asp:Panel>

<br />

    <!-- ================= STEP4 : ORDER TYPE ================= -->
<asp:Panel ID="pnlOrderType" runat="server" Visible="false"
    BorderWidth="1" Padding="10">

    <h3>Select Order Type</h3>

    <asp:RadioButtonList ID="rblOrderType" runat="server"
    RepeatDirection="Horizontal"
    AutoPostBack="True"
    OnSelectedIndexChanged="rblOrderType_SelectedIndexChanged">
    <asp:ListItem Text="Normal Order" Value="Normal" Selected="True" />
    <asp:ListItem Text="Emergency Order" Value="Emergency" />
</asp:RadioButtonList>

    <asp:Label ID="lblOrderTypeInfo" runat="server"
        ForeColor="Gray"
        Text="Emergency order will be processed faster." />
</asp:Panel>

    <br />
    <!-- ================= STEP 5 : SUMMARY ================= -->
<asp:Panel ID="pnlSummary" runat="server" Visible="false"
    BorderWidth="1" Padding="10">
    <h3>Order Summary</h3>

    Items Total: ₹<asp:Label ID="lblItemsTotal" runat="server" /><br />
    Delivery: ₹30<br />
    <asp:Panel ID="pnlEmergencyCharge" runat="server" Visible="false">
        Emergency Charge: ₹<asp:Label ID="lblEmergencyCharge" runat="server" />
        <br />
    </asp:Panel>

    <b>Grand Total:</b> ₹<asp:Label ID="lblGrandTotal" runat="server" />
</asp:Panel>

<br />

<!-- ================= STEP 6 : PAYMENT ================= -->
<asp:Panel ID="pnlPayment" runat="server" Visible="false"
    BorderWidth="1" Padding="10">
    <h3>Payment Method</h3>

    <asp:RadioButtonList ID="rblPayment" runat="server">
        <asp:ListItem Selected="True">Cash on Delivery</asp:ListItem>
        <asp:ListItem>Online Payment</asp:ListItem>

    </asp:RadioButtonList>
    
    <asp:Label ID="lblPaymentMsg" runat="server" ForeColor="Red" />
</asp:Panel>

<br />

<asp:Button ID="btnConfirm" runat="server"
    Text="Confirm Order" Visible="false"
    OnClick="btnConfirm_Click" />

<asp:Button ID="Button1" runat="server"
    Text="⬅ Back" Visible="false"
    OnClick="Button1_Click"/>
<br /><br />
<asp:Label ID="lblMsg" runat="server" />

</asp:Content>