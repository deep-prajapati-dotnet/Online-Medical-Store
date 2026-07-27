using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class MainCategory : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCategory();
        }
    }

    void LoadCategory()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM MainCategory", con);
        DataTable dt = new DataTable();
        da.Fill(dt);
        gvCategory.DataSource = dt;
        gvCategory.DataBind();
    }

    protected void btnAdd_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand(
            "INSERT INTO MainCategory(MainCategoryName, Description, IsActive, CreateDate) VALUES(@name,@desc,@active,GETDATE())", con);

        cmd.Parameters.AddWithValue("@name", txtName.Text);
        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
        cmd.Parameters.AddWithValue("@active", chkActive.Checked);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadCategory();
        Clear();
    }

    protected void gvCategory_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "EditRow")
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM MainCategory WHERE MainCategoryID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                hfCategoryID.Value = dr["MainCategoryID"].ToString();
                txtName.Text = dr["MainCategoryName"].ToString();
                txtDesc.Text = dr["Description"].ToString();
                chkActive.Checked = Convert.ToBoolean(dr["IsActive"]);
            }

            con.Close();
        }

        else if (e.CommandName == "DeleteRow")
        {
            SqlCommand cmd = new SqlCommand("DELETE FROM MainCategory WHERE MainCategoryID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LoadCategory();
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE MainCategory SET MainCategoryName=@name, Description=@desc, IsActive=@active WHERE MainCategoryID=@id", con);

        cmd.Parameters.AddWithValue("@name", txtName.Text);
        cmd.Parameters.AddWithValue("@desc", txtDesc.Text);
        cmd.Parameters.AddWithValue("@active", chkActive.Checked);
        cmd.Parameters.AddWithValue("@id", hfCategoryID.Value);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadCategory();
        Clear();
    }

    protected void btnClear_Click(object sender, EventArgs e)
    {
        Clear();
    }

    void Clear()
    {
        txtName.Text = "";
        txtDesc.Text = "";
        chkActive.Checked = false;
        hfCategoryID.Value = "";
    }
}