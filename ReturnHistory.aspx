<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReturnHistory.aspx.cs" Inherits="ReturnHistory" MasterPageFile="~/CustomerMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    Return History
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        .table {
            width: 100%;
            border-collapse: collapse;
            margin-top:20px;
        }
        .table th {
            background-color: #2d89ef;
            color: white;
            padding: 10px;
            text-align:center;
        }
        .table td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align:center;
        }
        .pending { color: orange; font-weight:bold; }
        .approved { color: green; font-weight:bold; }
        .rejected { color: red; font-weight:bold; }
    </style>



        <h2>Your Return History</h2>

        <asp:GridView ID="gvReturnHistory" runat="server" AutoGenerateColumns="False" CssClass="table">

            <Columns>

                <asp:BoundField DataField="ReturnID" HeaderText="Return ID" />

                <asp:BoundField DataField="OrderID" HeaderText="Order ID" />

                <asp:BoundField DataField="MedicineID" HeaderText="Medicine ID" />

                <asp:BoundField DataField="Qty" HeaderText="Quantity" />

                <asp:BoundField DataField="Reason" HeaderText="Reason" />

                <asp:BoundField DataField="Comments" HeaderText="Your Comments" />

                <asp:TemplateField HeaderText="Image">
                    <ItemTemplate>
                        <asp:Image ID="imgProof" runat="server" Width="70" Height="70"
                            ImageUrl='<%# Eval("ImagePath") == DBNull.Value || Eval("ImagePath")==null ? "" : Eval("ImagePath") %>' />
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="RequestDate" HeaderText="Request Date" 
                    DataFormatString="{0:dd-MM-yyyy hh:mm tt}" />

                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='<%# Eval("Status").ToString().ToLower() %>'>
                            <%# Eval("Status") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>

                <asp:BoundField DataField="AdminMessage" HeaderText="Admin Message" />

            </Columns>

        </asp:GridView>

</asp:Content>