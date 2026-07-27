using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class PrescriptionManagement : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadData();
        }
    }

    void LoadData()
    {
        string uid = Request.QueryString["uid"];
        string oid = Request.QueryString["oid"];

        if (string.IsNullOrEmpty(uid) || string.IsNullOrEmpty(oid))
            return;

        // 🔹 STEP 1: Order Date nikaalo
        SqlCommand cmd = new SqlCommand(
            "SELECT OrderDate FROM Orders WHERE OrderID=@oid", con);

        cmd.Parameters.AddWithValue("@oid", oid);

        con.Open();
        DateTime orderDate = Convert.ToDateTime(cmd.ExecuteScalar());
        con.Close();

        // 🔹 STEP 2: Matching Prescription lao
        string query = @"
    SELECT TOP 1 PrescriptionID, PrescriptionType, UploadDate,
           ExpiryDate, FilePath, Status
    FROM Prescription
    WHERE UserID=@uid
    AND UploadDate <= @odate
    ORDER BY UploadDate DESC";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@uid", uid);
        da.SelectCommand.Parameters.AddWithValue("@odate", orderDate);

        DataTable dt = new DataTable();
        da.Fill(dt);

        if (dt.Rows.Count == 0)
        {
            gvPrescription.Visible = false;
            lblMsg.Text = "✔ No prescription required for this order";
        }
        else
        {
            gvPrescription.Visible = true;
            gvPrescription.DataSource = dt;
            gvPrescription.DataBind();
            lblMsg.Text = "";
        }

    }

    protected void gvPrescription_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        string status = "";

        if (e.CommandName == "Approve")
            status = "Approved";
        else if (e.CommandName == "Reject")
            status = "Rejected";

        SqlCommand cmd = new SqlCommand(
            "UPDATE Prescription SET Status=@status WHERE PrescriptionID=@id", con);

        cmd.Parameters.AddWithValue("@status", status);
        cmd.Parameters.AddWithValue("@id", id);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadData();
    }
}