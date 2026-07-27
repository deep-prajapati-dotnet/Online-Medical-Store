using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SubCategory : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMainCategory();
            LoadSubCategory();
        }
    }

    void LoadMainCategory()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT MainCategoryID, MainCategoryName FROM MainCategory WHERE IsActive=1", con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        ddlMain.DataSource = dt;
        ddlMain.DataTextField = "MainCategoryName";
        ddlMain.DataValueField = "MainCategoryID";
        ddlMain.DataBind();

        ddlMain.Items.Insert(0, "-- Select Category --");
    }

    void LoadSubCategory()
    {
        string query = @"SELECT s.SubCategoryID, m.MainCategoryName, s.SubCategoryName,
                        s.Description, s.IsPrescriptionRequired, s.IsActive
                        FROM SubCategory s
                        INNER JOIN MainCategory m ON s.MainCategoryID = m.MainCategoryID";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvSub.DataSource = dt;
        gvSub.DataBind();
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand(
            "INSERT INTO SubCategory(MainCategoryID, SubCategoryName, Description, IsPrescriptionRequired, IsActive, CreateDate) VALUES(@mid,@name,@desc,@pres,@active,GETDATE())", con);

        cmd.Parameters.AddWithValue("@mid", ddlMain.SelectedValue);
        cmd.Parameters.AddWithValue("@name", txtSubName.Text);
        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
        cmd.Parameters.AddWithValue("@pres", chkPrescription.Checked);
        cmd.Parameters.AddWithValue("@active", chkActive.Checked);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadSubCategory();
        Clear();
    }

    protected void gvSub_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "EditRow")
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM SubCategory WHERE SubCategoryID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                hfSubID.Value = dr["SubCategoryID"].ToString();
                ddlMain.SelectedValue = dr["MainCategoryID"].ToString();
                txtSubName.Text = dr["SubCategoryName"].ToString();
                txtDesc.Text = dr["Description"].ToString();
                chkPrescription.Checked = Convert.ToBoolean(dr["IsPrescriptionRequired"]);
                chkActive.Checked = Convert.ToBoolean(dr["IsActive"]);
            }

            con.Close();
        }

        else if (e.CommandName == "DeleteRow")
        {
            SqlCommand cmd = new SqlCommand("DELETE FROM SubCategory WHERE SubCategoryID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LoadSubCategory();
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE SubCategory SET MainCategoryID=@mid, SubCategoryName=@name, Description=@desc, IsPrescriptionRequired=@pres, IsActive=@active WHERE SubCategoryID=@id", con);

        cmd.Parameters.AddWithValue("@mid", ddlMain.SelectedValue);
        cmd.Parameters.AddWithValue("@name", txtSubName.Text);
        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
        cmd.Parameters.AddWithValue("@pres", chkPrescription.Checked);
        cmd.Parameters.AddWithValue("@active", chkActive.Checked);
        cmd.Parameters.AddWithValue("@id", hfSubID.Value);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadSubCategory();
        Clear();
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        Clear();
    }

    void Clear()
    {
        ddlMain.SelectedIndex = 0;
        txtSubName.Text = "";
        txtDesc.Text = "";
        chkPrescription.Checked = false;
        chkActive.Checked = false;
        hfSubID.Value = "";
    }
}