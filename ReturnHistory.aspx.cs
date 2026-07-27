using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class ReturnHistory : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadHistory();
        }
    }

    private void LoadHistory()
    {
        // Check login
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        string userId = Session["UserID"].ToString();

        string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;
        SqlConnection con = new SqlConnection(cs);

        string query = @"
            SELECT ReturnID, OrderID, UserID, MedicineID, Qty, Reason, Comments,
                   ImagePath, RequestDate, Status, AdminMessage
            FROM ReturnOrders
            WHERE UserID = @UID
            ORDER BY RequestDate DESC";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@UID", userId);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        gvReturnHistory.DataSource = dr;
        gvReturnHistory.DataBind();

        dr.Close();
        con.Close();
    }
}