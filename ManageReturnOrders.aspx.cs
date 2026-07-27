using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class ManageReturnOrders : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
       ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadReturns();
        }
    }

    void LoadReturns()
    {
        string query = "SELECT * FROM ReturnOrders ORDER BY RequestDate DESC";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvReturns.DataSource = dt;
        gvReturns.DataBind();
    }

    protected void gvReturns_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        hfReturnID.Value = id.ToString();

        if (e.CommandName == "Approve")
        {
            UpdateStatus(id, "Approved");
        }
        else if (e.CommandName == "Reject")
        {
            UpdateStatus(id, "Rejected");
        }
    }

    void UpdateStatus(int returnID, string status)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE ReturnOrders SET Status=@status WHERE ReturnID=@id", con);

        cmd.Parameters.AddWithValue("@status", status);
        cmd.Parameters.AddWithValue("@id", returnID);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadReturns();
    }

    protected void btnSaveMsg_Click(object sender, EventArgs e)
    {
        if (hfReturnID.Value == "")
        {
            lblMsg.Text = "Select a return first";
            return;
        }

        SqlCommand cmd = new SqlCommand(
            "UPDATE ReturnOrders SET AdminMessage=@msg WHERE ReturnID=@id", con);

        cmd.Parameters.AddWithValue("@msg", txtMsg.Text);
        cmd.Parameters.AddWithValue("@id", hfReturnID.Value);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        lblMsg.Text = "Message saved";
        txtMsg.Text = "";

        LoadReturns();
    }
}