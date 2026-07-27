<%@ Page Language="C#" AutoEventWireup="true" CodeFile="EditAddress.aspx.cs" Inherits="EditAddress" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Edit Address
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

/* PAGE */
body {
    background: linear-gradient(135deg,#eef5ff,#f8fbff);
}

/* MAIN BOX */
.box {
    max-width: 900px;
    margin: 30px auto;
    padding: 25px 30px;
    background: #ffffff;
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.08);
}

/* TITLE */
.box h2 {
    text-align: center;
    margin-bottom: 25px;
    font-size: 26px;
    color: #2c3e50;
}

/* GRID FORM (IMPORTANT PART) */
.form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px 25px;
}

/* FULL WIDTH FIELD */
.full {
    grid-column: span 2;
}

/* LABEL */
label {
    font-weight: 600;
    font-size: 14px;
    color: #333;
}

/* INPUT */
input[type=text] {
    width: 100%;
    padding: 10px;
    margin-top: 5px;
    border: 1px solid #ccd3dc;
    border-radius: 6px;
    transition: 0.2s;
}

/* FOCUS EFFECT */
input[type=text]:focus {
    border-color: #0d6efd;
    outline: none;
    box-shadow: 0 0 0 2px rgba(13,110,253,0.15);
}

/* BUTTON */
.btn {
    width: 100%;
    padding: 12px;
    background: linear-gradient(45deg,#28a745,#34d058);
    border: none;
    border-radius: 8px;
    color: white;
    font-size: 16px;
    cursor: pointer;
    margin-top: 10px;
    transition: 0.2s;
}

.btn:hover {
    transform: translateY(-1px);
    background: #218838;
}

/* MESSAGE */
.msg {
    text-align: center;
    font-weight: bold;
    margin-top: 12px;
    color: green;
}

/* RESPONSIVE */
@media (max-width: 768px) {
    .form-grid {
        grid-template-columns: 1fr;
    }
}

</style>


<div class="box">
    <h2>📍 Edit Address</h2>

    <div class="form-grid">

        <div>
            <label>Full Name</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
        </div>

        <div>
            <label>Mobile Number</label>
            <asp:TextBox ID="txtMobile" runat="server"></asp:TextBox>
        </div>

        <div>
            <label>Email</label>
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
        </div>

        <div>
            <label>District</label>
            <asp:TextBox ID="txtDistrict" runat="server"></asp:TextBox>
        </div>

        <div>
            <label>Taluka</label>
            <asp:TextBox ID="txtTaluka" runat="server"></asp:TextBox>
        </div>

        <div>
            <label>City / Village</label>
            <asp:TextBox ID="txtCity" runat="server"></asp:TextBox>
        </div>

        <div class="full">
            <label>Pincode</label>
            <asp:TextBox ID="txtPincode" runat="server"></asp:TextBox>
        </div>

        <div class="full">
            <asp:Button ID="btnUpdateAddress" runat="server"
                Text="Update Address"
                CssClass="btn"
                OnClick="btnUpdateAddress_Click" />
        </div>

        <div class="full">
            <asp:Label ID="lblAddressMsg" runat="server" CssClass="msg"></asp:Label>
        </div>

    </div>
</div>

</asp:Content>