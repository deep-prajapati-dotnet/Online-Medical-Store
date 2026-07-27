<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ManageMedicineImages.aspx.cs" Inherits="ManageMedicineImages" MasterPageFile="~/AdminMaster.master"%>

<asp:Content ID="ContentTitle" ContentPlaceHolderID="TitleContent" runat="server">
    MedicineImage
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

<style>
body {
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background:#eef1f5;
    margin:0;
}

/* Container */
.container {
    width:100%;
    margin:25px auto;
}

/* Title */
h2 {
    text-align:center;
    color:#2c3e50;
}

/* Box */
.box {
    padding:20px;
    border-radius:10px;
    margin-top:20px;
    background:white;
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
}

/* Inputs */
select, input[type=file] {
    padding:6px;
    border:1px solid #ccc;
    border-radius:5px;
}

/* Checkbox */
input[type=checkbox] {
    margin-left:5px;
}

/* Buttons */
.btn {
    padding:6px 12px;
    border:none;
    border-radius:5px;
    cursor:pointer;
    margin:2px;
    color:white;
    font-size:12px;
}

/* Theme Colors */
.add { background:#2ecc71; }
.update { background:#3498db; }
.edit { background:#f39c12; }
.delete { background:#e74c3c; }
.primary { background:#8e44ad; }

/* Hover */
.add:hover { background:#27ae60; }
.update:hover { background:#2980b9; }
.edit:hover { background:#d68910; }
.delete:hover { background:#c0392b; }
.primary:hover { background:#6c3483; }

/* Image */
img {
    width:70px;
    height:70px;
    border-radius:8px;
    border:1px solid #ddd;
}

/* Grid */
.grid {
    overflow-x:auto;
}

.grid table {
    width:100%;
    border-collapse:collapse;
}

.grid th {
    background:#34495e;
    color:white;
    padding:10px;
    font-size:13px;
}

.grid td {
    padding:10px;
    border-bottom:1px solid #ddd;
    text-align:center;
}

.grid tr:hover {
    background:#f9f9f9;
}

</style>

<div class="container">

<h2>🧪 Manage Medicine Images</h2>

<!-- 🔽 Medicine Select -->
<div class="box">
    <b>Select Medicine:</b><br /><br />
    <asp:DropDownList ID="ddlMedicine" runat="server" AutoPostBack="true"
        OnSelectedIndexChanged="ddlMedicine_SelectedIndexChanged" Width="300px" />
</div>

<!-- 📸 Image Upload -->
<div class="box">
    <b>Add / Update Image</b><br /><br />

    <asp:FileUpload ID="fileUpload" runat="server" />

    <br /><br />

    <asp:CheckBox ID="chkPrimary" runat="server" Text="Set as Primary" />

    <asp:HiddenField ID="hfImageID" runat="server" />

    <br /><br />

    <asp:Button ID="btnSave" runat="server" Text="Save"
        CssClass="btn update"
        OnClick="btnSave_Click" />
</div>

<!-- 📋 Image List -->
<div class="box">

    <asp:Label ID="lblMedicineName" runat="server" Font-Bold="true" />

    <div class="grid">
    <asp:GridView ID="gvImages" runat="server" AutoGenerateColumns="False" DataKeyNames="ImageID">

        <Columns>

            <asp:BoundField DataField="ImageID" HeaderText="ID" />

            <asp:TemplateField HeaderText="Image">
                <ItemTemplate>
                    <img src='<%# Eval("ImagePath") %>' />
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="IsPrimary" HeaderText="Primary" />

            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>

                    <asp:Button ID="btnEdit" runat="server" Text="Edit"
                        CssClass="btn edit"
                        CommandArgument='<%# Eval("ImageID") %>'
                        OnClick="btnEdit_Click" />

                    <asp:Button ID="btnDelete" runat="server" Text="Delete"
                        CssClass="btn delete"
                        CommandArgument='<%# Eval("ImageID") %>'
                        OnClick="btnDelete_Click" />

                    <asp:Button ID="btnPrimary" runat="server" Text="Make Primary"
                        CssClass="btn primary"
                        CommandArgument='<%# Eval("ImageID") %>'
                        OnClick="btnPrimary_Click" />

                </ItemTemplate>
            </asp:TemplateField>

        </Columns>

    </asp:GridView>
    </div>

</div>

</div>

</asp:Content>