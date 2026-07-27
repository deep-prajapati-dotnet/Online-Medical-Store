<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SubCategory.aspx.cs" Inherits="SubCategory" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    SubCategory
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <style>
        body {
            font-family: 'Segoe UI', Tahoma;
            background: #eef1f5;
            margin: 0;
        }

        .container {
            width: 94%;
            margin: auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }

        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-weight: 600;
            color: #555;
        }

        input[type=text], textarea, select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            margin-top: 5px;
            transition: 0.3s;
        }

        input:focus, textarea:focus, select:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 5px rgba(52,152,219,0.3);
        }

        textarea {
            height: 80px;
        }

        .checkbox {
            margin-top: 10px;
            font-weight: 500;
        }

        .checkbox label {
            font-weight: normal;
            margin-left: 5px;
        }

        .btn {
            padding: 10px 18px;
            border: none;
            color: white;
            cursor: pointer;
            border-radius: 6px;
            margin-right: 10px;
            font-weight: 600;
            transition: 0.3s;
        }

        .btn-add { background: #27ae60; }
        .btn-update { background: #2980b9; }
        .btn-clear { background: #7f8c8d; }

        .btn:hover {
            opacity: 0.85;
        }

        .grid {
            margin-top: 30px;
        }

        .grid table {
            width: 100%;
            border-collapse: collapse;
        }

        .grid th {
            background: #34495e;
            color: white;
            padding: 10px;
        }

        .grid td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
        }

        .grid tr:hover {
            background: #f2f2f2;
        }

        .grid input[type=submit] {
            padding: 6px 10px;
            margin-right: 5px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            color: white;
        }

        .grid input[value=Edit] {
            background: #3498db;
        }

        .grid input[value=Delete] {
            background: #e74c3c;
        }

    </style>

<div class="container">
    <h2>Sub Category Management</h2>

    <asp:HiddenField ID="hfSubID" runat="server" />

    <div class="form-group">
        <label>Main Category</label>
        <asp:DropDownList ID="ddlMain" runat="server"></asp:DropDownList>
    </div>

    <div class="form-group">
        <label>Sub Category Name</label>
        <asp:TextBox ID="txtSubName" runat="server" />
    </div>

    <div class="form-group">
        <label>Description</label>
        <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" />
    </div>

    <div class="checkbox">
        <asp:CheckBox ID="chkPrescription" runat="server" />
        <label>Prescription Required</label>
    </div>

    <div class="checkbox">
        <asp:CheckBox ID="chkActive" runat="server" />
        <label>Active</label>
    </div>

    <br />

    <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn btn-add" OnClick="btnAdd_Click" />
    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-update" OnClick="btnUpdate_Click" />
    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-clear" OnClick="btnClear_Click" />

    <!-- Grid -->
    <div class="grid">
        <asp:GridView ID="gvSub" runat="server" AutoGenerateColumns="false"
            DataKeyNames="SubCategoryID"
            OnRowCommand="gvSub_RowCommand">

            <Columns>
                <asp:BoundField DataField="SubCategoryID" HeaderText="ID" />
                <asp:BoundField DataField="MainCategoryName" HeaderText="Main Category" />
                <asp:BoundField DataField="SubCategoryName" HeaderText="Sub Category" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:CheckBoxField DataField="IsPrescriptionRequired" HeaderText="Prescription" />
                <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />

                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" Text="Edit"
                            CommandName="EditRow"
                            CommandArgument='<%# Eval("SubCategoryID") %>' />

                        <asp:Button ID="btnDelete" runat="server" Text="Delete"
                            CommandName="DeleteRow"
                            CommandArgument='<%# Eval("SubCategoryID") %>'
                            OnClientClick="return confirm('Delete this subcategory?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>
    </div>

</div>

</asp:Content>