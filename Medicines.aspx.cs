using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class Medicines : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMain();
            LoadMed();
        }
    }

    void LoadMain()
    {
        SqlDataAdapter da = new SqlDataAdapter(
            "SELECT MainCategoryID, MainCategoryName FROM MainCategory WHERE IsActive=1", con);

        DataTable dt = new DataTable();
        da.Fill(dt);

        ddlMain.DataSource = dt;
        ddlMain.DataTextField = "MainCategoryName";
        ddlMain.DataValueField = "MainCategoryID";
        ddlMain.DataBind();

        ddlMain.Items.Insert(0, new System.Web.UI.WebControls.ListItem("--Select--", "0"));
    }

    void LoadSub(int mainID)
    {
        SqlDataAdapter da = new SqlDataAdapter(
            "SELECT SubCategoryID, SubCategoryName FROM SubCategory WHERE MainCategoryID=@id", con);

        da.SelectCommand.Parameters.AddWithValue("@id", mainID);

        DataTable dt = new DataTable();
        da.Fill(dt);

        ddlSub.DataSource = dt;
        ddlSub.DataTextField = "SubCategoryName";
        ddlSub.DataValueField = "SubCategoryID";
        ddlSub.DataBind();

        ddlSub.Items.Insert(0, new System.Web.UI.WebControls.ListItem("--Select--", "0"));
    }

    protected void ddlMain_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlMain.SelectedValue != "0")
            LoadSub(Convert.ToInt32(ddlMain.SelectedValue));
    }

    void LoadMed()
    {
        string query = @"
    SELECT 
        m.MedicineID,
        m.MedicineName,
        m.Price,
        m.StockQty,
        m.Manufacturer,
        m.ExpiryDate,
        m.Description,
        m.IsPrescriptionRequired,
        m.IsActive,
        m.ImagePath,
        mc.MainCategoryName,
        sc.SubCategoryName
    FROM Medicines m
    INNER JOIN MainCategory mc ON m.MainCategoryID = mc.MainCategoryID
    INNER JOIN SubCategory sc ON m.SubCategoryID = sc.SubCategoryID";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvMed.DataSource = dt;
        gvMed.DataBind();
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        string path = "";

        if (fuImage.HasFile)
        {
            string folder = Server.MapPath("~/MedicineImages/");
            if (!Directory.Exists(folder))
                Directory.CreateDirectory(folder);

            string filename = Guid.NewGuid() + Path.GetExtension(fuImage.FileName);
            path = "/MedicineImages/" + filename;

            fuImage.SaveAs(Server.MapPath(path));
        }

        SqlCommand cmd = new SqlCommand(@"
        INSERT INTO Medicines
        (MedicineName, Price, StockQty, Manufacturer, ExpiryDate, Description,
         IsPrescriptionRequired, ImagePath, MainCategoryID, SubCategoryID, IsActive, CreatedDate)
        VALUES(@name,@price,@stock,@manu,@exp,@desc,@pres,@img,@main,@sub,@active,GETDATE())", con);

        cmd.Parameters.AddWithValue("@name", txtName.Text);
        cmd.Parameters.AddWithValue("@price", txtPrice.Text);
        cmd.Parameters.AddWithValue("@stock", txtStock.Text);
        cmd.Parameters.AddWithValue("@manu", txtManu.Text);
        cmd.Parameters.AddWithValue("@exp", txtExpiry.Text);
        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
        cmd.Parameters.AddWithValue("@pres", ddlPrescription.SelectedValue);
        cmd.Parameters.AddWithValue("@img", path);
        cmd.Parameters.AddWithValue("@main", ddlMain.SelectedValue);
        cmd.Parameters.AddWithValue("@sub", ddlSub.SelectedValue);
        cmd.Parameters.AddWithValue("@active", chkActive.Checked);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadMed();
        Clear();
    }

    protected void gvMed_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "DeleteRow")
        {
            try
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Medicines WHERE MedicineID=@id", con);
                cmd.Parameters.AddWithValue("@id", id);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "✔ Medicine deleted successfully";

                LoadMed();
            }
            catch (Exception ex)
            {
                con.Close();

                // ❌ FK constraint error (already used)
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "❌ This medicine is already used in orders, cannot delete.";
            }
        }
        if (e.CommandName == "EditRow")
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Medicines WHERE MedicineID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();

            string mainID = "", subID = "";

            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                if (dr.Read())
                {
                    hfID.Value = dr["MedicineID"].ToString();
                    txtName.Text = dr["MedicineName"].ToString();
                    txtPrice.Text = dr["Price"].ToString();
                    txtStock.Text = dr["StockQty"].ToString();
                    txtManu.Text = dr["Manufacturer"].ToString();
                    txtExpiry.Text = Convert.ToDateTime(dr["ExpiryDate"]).ToString("yyyy-MM-dd");
                    txtDesc.Text = dr["Description"].ToString();
                    ddlPrescription.SelectedValue = dr["IsPrescriptionRequired"].ToString();
                    chkActive.Checked = Convert.ToBoolean(dr["IsActive"]);

                    mainID = dr["MainCategoryID"].ToString();
                    subID = dr["SubCategoryID"].ToString();
                }
            }

            con.Close();

            ddlMain.SelectedValue = mainID;
            LoadSub(Convert.ToInt32(mainID));
            ddlSub.SelectedValue = subID;
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        string path = "";

        if (fuImage.HasFile)
        {
            string filename = Guid.NewGuid() + Path.GetExtension(fuImage.FileName);
            path = "/MedicineImages/" + filename;

            fuImage.SaveAs(Server.MapPath(path));
        }

        string query = @"UPDATE Medicines SET 
        MedicineName=@name, Price=@price, StockQty=@stock,
        Manufacturer=@manu, ExpiryDate=@exp, Description=@desc,
        IsPrescriptionRequired=@pres,
        MainCategoryID=@main, SubCategoryID=@sub, IsActive=@active";

        if (path != "")
            query += ", ImagePath=@img";

        query += " WHERE MedicineID=@id";

        SqlCommand cmd = new SqlCommand(query, con);

        cmd.Parameters.AddWithValue("@name", txtName.Text);
        cmd.Parameters.AddWithValue("@price", txtPrice.Text);
        cmd.Parameters.AddWithValue("@stock", txtStock.Text);
        cmd.Parameters.AddWithValue("@manu", txtManu.Text);
        cmd.Parameters.AddWithValue("@exp", txtExpiry.Text);
        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
        cmd.Parameters.AddWithValue("@pres", ddlPrescription.SelectedValue);
        cmd.Parameters.AddWithValue("@main", ddlMain.SelectedValue);
        cmd.Parameters.AddWithValue("@sub", ddlSub.SelectedValue);
        cmd.Parameters.AddWithValue("@active", chkActive.Checked);
        cmd.Parameters.AddWithValue("@id", hfID.Value);

        if (path != "")
            cmd.Parameters.AddWithValue("@img", path);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadMed();
        Clear();
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        Clear();
    }

    void Clear()
    {
        txtName.Text = "";
        txtPrice.Text = "";
        txtStock.Text = "";
        txtManu.Text = "";
        txtExpiry.Text = "";
        txtDesc.Text = "";
        chkActive.Checked = false;
        ddlMain.SelectedIndex = 0;
        ddlSub.Items.Clear();
        hfID.Value = "";
    }
}