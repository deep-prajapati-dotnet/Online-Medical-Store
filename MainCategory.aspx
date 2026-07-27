<%@ Page Language="C#" AutoEventWireup="true" CodeFile="MainCategory.aspx.cs" Inherits="MainCategory"  MasterPageFile="~/AdminMaster.master"  %>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    MainCategory
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        body {
            font-family: 'Segoe UI', Tahoma;
            background: #eef1f5;
            margin: 0;
        }

        /* Container Card */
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

        /* Form Layout */
        .form-group {
            margin-bottom: 15px;
        }

        label {
            font-weight: 600;
            color: #555;
        }

        input[type=text], textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 6px;
            margin-top: 5px;
            transition: 0.3s;
        }

        input[type=text]:focus, textarea:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 5px rgba(52,152,219,0.3);
        }

        textarea {
            height: 80px;
        }

        /* Checkbox */
        .checkbox {
            margin-top: 10px;
            font-weight: 500;
        }

        /* Buttons */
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

        /* Grid */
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

        /* Grid Buttons */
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
    <h2>Main Category Management</h2>

    <asp:HiddenField ID="hfCategoryID" runat="server" />

    <div class="form-group">
        <label>Category Name</label>
        <asp:TextBox ID="txtName" runat="server" />
    </div>

    <div class="form-group">
        <label>Description</label>
        <asp:TextBox ID="txtDesc" runat="server" TextMode="MultiLine" />
    </div>

    <div class="checkbox">
        <asp:CheckBox ID="chkActive" runat="server" /> Active
    </div>

    <br />

    <asp:Button ID="btnAdd" runat="server" Text="Add" CssClass="btn btn-add" OnClick="btnAdd_Click" />
    <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-update" OnClick="btnUpdate_Click" />
    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-clear" OnClick="btnClear_Click" />

    <!-- Grid -->
    <div class="grid">
        <asp:GridView ID="gvCategory" runat="server" AutoGenerateColumns="false" DataKeyNames="MainCategoryID"
            OnRowCommand="gvCategory_RowCommand">

            <Columns>
                <asp:BoundField DataField="MainCategoryID" HeaderText="ID" />
                <asp:BoundField DataField="MainCategoryName" HeaderText="Name" />
                <asp:BoundField DataField="Description" HeaderText="Description" />
                <asp:CheckBoxField DataField="IsActive" HeaderText="Active" />

                <asp:TemplateField>
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" Text="Edit"
                            CommandName="EditRow"
                            CommandArgument='<%# Eval("MainCategoryID") %>' />

                        <asp:Button ID="btnDelete" runat="server" Text="Delete"
                            CommandName="DeleteRow"
                            CommandArgument='<%# Eval("MainCategoryID") %>' 
                            OnClientClick="return confirm('Delete this category?');" />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>

        </asp:GridView>
    </div>

</div>
</asp:Content>