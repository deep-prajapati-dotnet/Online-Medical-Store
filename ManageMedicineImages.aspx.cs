using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class ManageMedicineImages : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadMedicines();
        }
    }

    // 🔽 Load Medicine List
    void LoadMedicines()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT MedicineID, MedicineName FROM Medicines", con);

            DataTable dt = new DataTable();
            da.Fill(dt);

            ddlMedicine.DataSource = dt;
            ddlMedicine.DataTextField = "MedicineName";
            ddlMedicine.DataValueField = "MedicineID";
            ddlMedicine.DataBind();

            ddlMedicine.Items.Insert(0, "-- Select Medicine --");
        }
    }

    // 🔄 On Medicine Select
    protected void ddlMedicine_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlMedicine.SelectedIndex > 0)
        {
            lblMedicineName.Text = "Images of: " + ddlMedicine.SelectedItem.Text;
            LoadImages();
        }
    }

    // 📸 Load Images
    void LoadImages()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT ImageID, ImagePath, IsPrimary FROM MedicineImages WHERE MedicineID=@mid", con);

            da.SelectCommand.Parameters.AddWithValue("@mid", ddlMedicine.SelectedValue);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvImages.DataSource = dt;
            gvImages.DataBind();
        }
    }

    // 💾 Save (Add / Update)
    protected void btnSave_Click(object sender, EventArgs e)
    {
        if (ddlMedicine.SelectedIndex == 0) return;

        string path = "";

        if (fileUpload.HasFile)
        {
            path = "/MedicineImages/" + fileUpload.FileName;
            fileUpload.SaveAs(Server.MapPath(path));
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // Primary reset
            if (chkPrimary.Checked)
            {
                SqlCommand reset = new SqlCommand(
                    "UPDATE MedicineImages SET IsPrimary=0 WHERE MedicineID=@mid", con);
                reset.Parameters.AddWithValue("@mid", ddlMedicine.SelectedValue);
                reset.ExecuteNonQuery();
            }

            if (hfImageID.Value == "") // ADD
            {
                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO MedicineImages (MedicineID, ImagePath, IsPrimary) VALUES (@mid, @path, @pri)", con);

                cmd.Parameters.AddWithValue("@mid", ddlMedicine.SelectedValue);
                cmd.Parameters.AddWithValue("@path", path);
                cmd.Parameters.AddWithValue("@pri", chkPrimary.Checked);

                cmd.ExecuteNonQuery();
            }
            else // UPDATE
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE MedicineImages SET ImagePath=@path, IsPrimary=@pri WHERE ImageID=@id", con);

                cmd.Parameters.AddWithValue("@path", path);
                cmd.Parameters.AddWithValue("@pri", chkPrimary.Checked);
                cmd.Parameters.AddWithValue("@id", hfImageID.Value);

                cmd.ExecuteNonQuery();
            }
        }

        hfImageID.Value = "";
        LoadImages();
    }

    // ✏️ Edit
    protected void btnEdit_Click(object sender, EventArgs e)
    {
        int id = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT * FROM MedicineImages WHERE ImageID=@id", con);

            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                hfImageID.Value = id.ToString();
                chkPrimary.Checked = Convert.ToBoolean(dr["IsPrimary"]);
            }
        }
    }

    // ❌ Delete
    protected void btnDelete_Click(object sender, EventArgs e)
    {
        int id = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand("DELETE FROM MedicineImages WHERE ImageID=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        LoadImages();
    }

    // ⭐ Make Primary
    protected void btnPrimary_Click(object sender, EventArgs e)
    {
        int id = Convert.ToInt32(((System.Web.UI.WebControls.Button)sender).CommandArgument);

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            SqlCommand reset = new SqlCommand(
                "UPDATE MedicineImages SET IsPrimary=0 WHERE MedicineID=@mid", con);
            reset.Parameters.AddWithValue("@mid", ddlMedicine.SelectedValue);
            reset.ExecuteNonQuery();

            SqlCommand set = new SqlCommand(
                "UPDATE MedicineImages SET IsPrimary=1 WHERE ImageID=@id", con);
            set.Parameters.AddWithValue("@id", id);
            set.ExecuteNonQuery();
        }

        LoadImages();
    }
}