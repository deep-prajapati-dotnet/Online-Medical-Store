<%@ Page Language="C#" AutoEventWireup="true" CodeFile="OrderDetails.aspx.cs" Inherits="OrderDetails" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Order Details
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

    /* Page Title */
    .page-title {
        font-size: 24px;
        font-weight: 600;
        color: #2c3e50;
        margin-bottom: 20px;
    }

    /* Card */
    .card {
        background: #fff;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        margin-bottom: 20px;
    }

    /* Order Info */
    .order-info div {
        margin-bottom: 8px;
        font-size: 14px;
    }

    .order-info b {
        color: #34495e;
        display: inline-block;
        width: 130px;
    }

    /* Button */
    .btn-print {
        background: #28a745;
        color: #fff;
        border: none;
        padding: 10px 18px;
        border-radius: 6px;
        font-weight: 500;
        cursor: pointer;
    }

    .btn-print:hover {
        background: #218838;
    }

    /* Table */
    .table-card {
        background: #fff;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        overflow-x: auto;
    }

    .table-card table {
        width: 100%;
        border-collapse: collapse;
    }

    .table-card th {
        background: linear-gradient(45deg, #0d6efd, #2caaff);
        color: white;
        padding: 12px;
        text-align: left;
    }

    .table-card td {
        padding: 12px;
        border-bottom: 1px solid #eee;
    }

    .table-card tr:hover {
        background: #f5f9ff;
    }

    /* Image */
    .table-card img {
        border-radius: 8px;
        border: 1px solid #ddd;
    }

    /* Return Button */
    .btnReturn {
        background: #ffe5e5 !important;
        border: 1px solid #ff6b6b !important;
        color: #d63031 !important;
        padding: 5px 10px;
        border-radius: 5px;
        cursor: pointer;
    }

    .btnReturn:hover {
        background: #ffcccc !important;
    }

    /* Back Link */
    .back-link {
        display: inline-block;
        margin-top: 15px;
        color: #0d6efd;
        font-weight: 500;
    }

    .back-link:hover {
        text-decoration: underline;
    }

    /* Message */
    #<%= lblMsg.ClientID %> {
        display: block;
        margin-top: 15px;
        font-weight: 500;
        color: red;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .page-title { font-size: 20px; }
        .order-info b { width: 110px; }
    }

</style>

<div class="content">

    <div class="page-title">📄 Order Details</div>

    <!-- ORDER INFO -->
    <div class="card order-info">
        <div><b>Order ID:</b> <asp:Label ID="lblOrderID" runat="server" /></div>
        <div><b>Order Date:</b> <asp:Label ID="lblOrderDate" runat="server" /></div>
        <div><b>Order Type:</b> <asp:Label ID="lblOrderType" runat="server" /></div>
        <div><b>Status:</b> <asp:Label ID="lblStatus" runat="server" /></div>
        <div><b>Total Amount:</b> ₹<asp:Label ID="lblTotal" runat="server" /></div>
    </div>

    <!-- PRINT BUTTON -->
    <asp:Button ID="btnPrint"
        runat="server"
        Text="🖨 Print Slip"
        CssClass="btn-print"
        OnClick="btnPrint_Click" />

    <!-- MEDICINE LIST -->
    <div class="page-title" style="margin-top:25px;">💊 Medicines</div>

    <div class="table-card">

        <asp:GridView ID="gvOrderDetails" runat="server"
            AutoGenerateColumns="false"
            Width="100%"
            BorderWidth="0"
            CellPadding="0"
            OnRowCommand="gvOrderDetails_RowCommand"
            OnRowDataBound="gvOrderDetails_RowDataBound"> 

            <Columns>

                <asp:TemplateField HeaderText="Image">
                    <ItemTemplate>
                        <asp:Image ID="imgMed" runat="server"
                            ImageUrl='<%# Eval("ImagePath") %>'
                            Width="60"
                            Height="60"
                            AlternateText="No Image" />
                    </ItemTemplate>
                    <ItemStyle HorizontalAlign="Center" />
                </asp:TemplateField>

                <asp:BoundField DataField="MedicineName" HeaderText="Medicine" />

                <asp:BoundField DataField="Quantity" HeaderText="Qty" ItemStyle-HorizontalAlign="Center" />

                <asp:BoundField DataField="Price" HeaderText="Price"
                    DataFormatString="₹{0:0.00}" ItemStyle-HorizontalAlign="Right" />

                <asp:BoundField DataField="TotalPrice" HeaderText="Total"
                    DataFormatString="₹{0:0.00}" ItemStyle-HorizontalAlign="Right" />

                <asp:TemplateField HeaderText="Prescription">
                    <ItemTemplate>
                        <%# Eval("IsPrescriptionRequired").ToString() == "Yes" ? "Required" : "Not Required" %>
                    </ItemTemplate>
                    <ItemStyle HorizontalAlign="Center" />
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Return">
                    <ItemTemplate>
                        <asp:Button ID="btnReturn" runat="server"
                            Text="Return"
                            CommandName="ReturnItem"
                            CommandArgument='<%# Eval("MedicineID") + "|" + Eval("Quantity") %>'
                            CssClass="btnReturn" />
                    </ItemTemplate>
                    <ItemStyle HorizontalAlign="Center" />
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

    <!-- BACK -->
    <asp:HyperLink ID="hlBack" runat="server" NavigateUrl="MyOrders.aspx" CssClass="back-link">
        ⬅ Back to My Orders
    </asp:HyperLink>

    <asp:Label ID="lblMsg" runat="server" />

</div>

</asp:Content>