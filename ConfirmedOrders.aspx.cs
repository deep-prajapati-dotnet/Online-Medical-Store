using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

public partial class ConfirmedOrders : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOrders();
        }
    }

    void LoadOrders()
    {
        string query = @"
        SELECT o.OrderID, u.Name, o.OrderDate, o.TotalAmount, o.OrderStatus
        FROM Orders o
        INNER JOIN Users u ON o.UserID = u.UserID
        WHERE o.OrderStatus IN ('Confirmed','Packed','Shipped')";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvOrders.DataSource = dt;
        gvOrders.DataBind();
    }

    protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "Pack")
            UpdateStatus(id, "Packed");

        else if (e.CommandName == "Ship")
            UpdateStatus(id, "Shipped");

        else if (e.CommandName == "Deliver")
            UpdateStatus(id, "Delivered");

        else if (e.CommandName == "Cancel")
            UpdateStatus(id, "Cancelled");
    }

    void UpdateStatus(int id, string status)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE Orders SET OrderStatus=@status WHERE OrderID=@id", con);

        cmd.Parameters.AddWithValue("@status", status);
        cmd.Parameters.AddWithValue("@id", id);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadOrders();
    }

    // 🔥 Dynamic Button Logic
    protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string status = DataBinder.Eval(e.Row.DataItem, "OrderStatus").ToString();

            Button btnPack = (Button)e.Row.FindControl("btnPack");
            Button btnShip = (Button)e.Row.FindControl("btnShip");
            Button btnDeliver = (Button)e.Row.FindControl("btnDeliver");
            Button btnCancel = (Button)e.Row.FindControl("btnCancel");
            Label lblStatus = (Label)e.Row.FindControl("lblStatus");

            // Hide all first
            btnPack.Visible = false;
            btnShip.Visible = false;
            btnDeliver.Visible = false;

            // Show based on status
            if (status == "Confirmed")
            {
                btnPack.Visible = true;
                btnCancel.Visible = true;
                lblStatus.CssClass += " confirmed";
            }
            else if (status == "Packed")
            {
                btnShip.Visible = true;
                lblStatus.CssClass += " packed";
            }
            else if (status == "Shipped")
            {
                btnDeliver.Visible = true;
                lblStatus.CssClass += " shipped";
            }
        }
    }
}