<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Cart.aspx.cs" Inherits="Cart" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    My Cart
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>

    /* Title */
    h2 {
        font-size: 24px;
        font-weight: 600;
        color: #2c3e50;
        margin-bottom: 15px;
    }

    /* GridView Styling */
    #<%= gvCart.ClientID %> {
        width: 100%;
        border-collapse: collapse;
        background: #fff;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        border-radius: 10px;
        overflow: hidden;
    }

    #<%= gvCart.ClientID %> th {
        background: linear-gradient(45deg, #0d6efd, #2caaff);
        color: #fff;
        padding: 12px;
        text-align: left;
    }

    #<%= gvCart.ClientID %> td {
        padding: 12px;
        border-bottom: 1px solid #eee;
    }

    #<%= gvCart.ClientID %> tr:hover {
        background: #f5f9ff;
    }

    /* Buttons */
    input[type="submit"] {
        padding: 5px 10px;
        border-radius: 5px;
        border: none;
        background: #0d6efd;
        color: #fff;
        cursor: pointer;
    }

    input[type="submit"]:hover {
        background: #0b5ed7;
    }

    /* Remove button */
    input[value="Remove"] {
        background: #dc3545 !important;
    }

    /* Summary Panel */
    #<%= pnlSummary.ClientID %> {
        background: #fff;
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.08);
        margin-top: 20px;
        max-width: 350px;
    }

    /* Checkout Button */
    #<%= btnPlaceOrder.ClientID %> {
    padding: 12px 20px;
    background: #28a745;
    color: #fff;
    border: none;
    border-radius: 8px;
    font-weight: 600;
    cursor: pointer;
    float: right;   
    margin-right: 600px;
    margin-top: -150px;

    }

    #<%= btnPlaceOrder.ClientID %>:hover {
        background: #218838;
    }

    /* Continue Link */
    #<%= hlContinue.ClientID %> {
        display: inline-block;
        color: #0d6efd;
        font-weight: 500;
        float: right;   
        margin-right: 600px;
        margin-top: -130px;
    }

    /* Message */
    #<%= lblMsg.ClientID %> {
        color: red;
        font-weight: 500;
    }

</style>

<h2>🛒 My Cart</h2>

<asp:Label ID="lblMsg" runat="server"></asp:Label>
<br /><br />

<asp:GridView ID="gvCart" runat="server" AutoGenerateColumns="False"
    OnRowCommand="gvCart_RowCommand" EmptyDataText="Your cart is empty">

    <Columns>

        <asp:BoundField DataField="MedicineName" HeaderText="Medicine" />

        <asp:BoundField DataField="Price" HeaderText="Price (₹)" />

        <asp:TemplateField HeaderText="Quantity">
            <ItemTemplate>
                <asp:Button ID="btnMinus" runat="server" Text="-"
                    CommandName="Minus"
                    CommandArgument='<%# Eval("CartID") %>' />

                <asp:Label ID="lblQty" runat="server"
                    Text='<%# Eval("Quantity") %>' />

                <asp:Button ID="btnPlus" runat="server" Text="+"
                    CommandName="Plus"
                    CommandArgument='<%# Eval("CartID") %>' />
            </ItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Total (₹)">
            <ItemTemplate>
                <%# Convert.ToInt32(Eval("Quantity")) * Convert.ToDecimal(Eval("Price")) %>
            </ItemTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Action">
            <ItemTemplate>
                <asp:Button ID="btnRemove" runat="server" Text="Remove"
                    CommandName="Remove"
                    CommandArgument='<%# Eval("CartID") %>' />
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>

<br />

<asp:Panel ID="pnlSummary" runat="server" BorderWidth="1" Padding="10">
    <b>Price Summary</b><br /><br />
    Subtotal : ₹ <asp:Label ID="lblSubTotal" runat="server"></asp:Label><br />
    Delivery : ₹ <asp:Label ID="lblDelivery" runat="server"></asp:Label><br />
    <hr />
    <b>Total Payable : ₹ <asp:Label ID="lblTotal" runat="server"></asp:Label></b>
</asp:Panel>

<br />

<asp:Button ID="btnPlaceOrder" runat="server"
    Text="Proceed to Checkout"
    OnClick="btnPlaceOrder_Click" />

<br /><br /><br />

<asp:HyperLink ID="hlContinue" runat="server"
    NavigateUrl="UserHome.aspx">
    ⬅ Continue Shopping
</asp:HyperLink>

</asp:Content>