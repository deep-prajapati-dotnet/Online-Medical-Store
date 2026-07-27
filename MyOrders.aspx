<%@ Page Language="C#" AutoEventWireup="true"
    CodeFile="MyOrders.aspx.cs" Inherits="MyOrders" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    My Orders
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

    /* Card Container */
    .order-card {
        background: #fff;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        overflow-x: auto;
    }

    /* Grid Table */
    .order-card table {
        width: 100%;
        border-collapse: collapse;
        font-size: 14px;
    }

    /* Header */
    .order-card th {
        background: linear-gradient(45deg, #0d6efd, #2caaff);
        color: white;
        padding: 14px;
        text-align: left;
        font-weight: 600;
        font-size: 14px;
    }

    /* Rows */
    .order-card td {
        padding: 12px;
        border-bottom: 1px solid #eee;
    }

    /* Hover Effect */
    .order-card tr:hover {
        background: #f5f9ff;
        transition: 0.3s;
    }

    /* Links */
    .order-card a {
        color: #0d6efd;
        font-weight: 500;
    }

    .order-card a:hover {
        text-decoration: underline;
    }

    /* Cancel Button Style */
    .order-card a[style*="Red"] {
        color: #dc3545 !important;
        font-weight: 600;
    }

    /* Message */
    #<%= lblMsg.ClientID %> {
        display: block;
        margin-top: 15px;
        font-weight: 500;
        color: green;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .order-card {
            padding: 15px;
        }

        .page-title {
            font-size: 20px;
        }

        .order-card table {
            font-size: 12px;
        }
    }

</style>

<div class="content">

    <div class="page-title">📦 My Orders</div>

    <div class="order-card">

        <asp:GridView ID="gvOrders" runat="server"
            AutoGenerateColumns="false"
            Width="100%"
            BorderWidth="0"
            CellPadding="0"
            OnRowCommand="gvOrders_RowCommand">

            <Columns>

                <asp:BoundField DataField="OrderID" HeaderText="Order ID" />

                <asp:BoundField DataField="OrderDate" HeaderText="Order Date"
                    DataFormatString="{0:dd-MMM-yyyy}" />

                <asp:BoundField DataField="OrderPriority" HeaderText="Order Type" />

                <asp:BoundField DataField="OrderStatus" HeaderText="Status" />

                <asp:BoundField DataField="TotalAmount" HeaderText="Total Amount"
                    DataFormatString="₹{0:0.00}" />

                <asp:TemplateField HeaderText="Details">
                    <ItemTemplate>
                        <asp:HyperLink ID="lnkView" runat="server"
                            Text="View"
                            NavigateUrl='<%# "OrderDetails.aspx?oid=" + Eval("OrderID") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:LinkButton ID="btnCancel" runat="server"
                            Text="Cancel"
                            CommandName="CancelOrder"
                            CommandArgument='<%# Eval("OrderID") %>'
                            ForeColor="Red"
                            OnClientClick="return confirm('Are you sure you want to cancel this order?');"
                            Visible='<%# Eval("OrderStatus").ToString() == "Pending" || Eval("OrderStatus").ToString() == "Confirmed" %>' />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:TemplateField HeaderText="Track">
                    <ItemTemplate>
                        <asp:HyperLink runat="server"
                            Text="Track Order"
                            NavigateUrl='<%# "OrderTracking.aspx?oid=" + Eval("OrderID") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

            </Columns>

        </asp:GridView>

    </div>

    <asp:Label ID="lblMsg" runat="server" />

</div>

</asp:Content>