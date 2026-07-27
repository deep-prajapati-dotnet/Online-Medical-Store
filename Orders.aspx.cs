using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

public partial class Orders : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadOrders("All");
        }
    }

    void LoadOrders(string status)
    {
        string query = @"
        SELECT o.OrderID,o.UserID, u.Name, o.OrderDate, o.OrderPriority,
               o.TotalAmount, o.PaymentMethod, o.PaymentStatus, o.OrderStatus
            
        FROM Orders o
        INNER JOIN Users u ON o.UserID = u.UserID";

        if (status != "All")
        {
            query += " WHERE o.OrderStatus = @status";
        }
        query += " ORDER BY CASE WHEN o.OrderPriority = 'Emergency' THEN 0 ELSE 1 END, o.OrderDate DESC";
        SqlDataAdapter da = new SqlDataAdapter(query, con);

        if (status != "All")
            da.SelectCommand.Parameters.AddWithValue("@status", status);

        DataTable dt = new DataTable();
        da.Fill(dt);

        gvOrders.DataSource = dt;
        gvOrders.DataBind();
    }

    protected void ddlStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        LoadOrders(ddlStatus.SelectedValue);
    }

    protected void gvOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "Confirm")
        {
            UpdateStatus(id, "Confirmed");
        }
        else if (e.CommandName == "Deliver")
        {
            UpdateStatus(id, "Delivered");
        }
        else if (e.CommandName == "Cancel")
        {
            UpdateStatus(id, "Cancelled");
        }
    }

    void UpdateStatus(int orderID, string status)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE Orders SET OrderStatus=@status WHERE OrderID=@id", con);

        cmd.Parameters.AddWithValue("@status", status);
        cmd.Parameters.AddWithValue("@id", orderID);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadOrders(ddlStatus.SelectedValue);
    }
    protected void gvOrders_RowDataBound(object sender, System.Web.UI.WebControls.GridViewRowEventArgs e)
    {
        if (e.Row.RowType == System.Web.UI.WebControls.DataControlRowType.DataRow)
        {
            DataRowView drv = (DataRowView)e.Row.DataItem;
            string status = drv["OrderStatus"].ToString();

            System.Web.UI.WebControls.Button btnInvoice =
                (System.Web.UI.WebControls.Button)e.Row.FindControl("btnInvoice");

            if (btnInvoice != null)
            {
                if (status == "Delivered" || status == "Shipped")
                {
                    btnInvoice.Visible = true;
                }
                else
                {
                    btnInvoice.Visible = false;
                }
            }
        }
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            string priority = DataBinder.Eval(e.Row.DataItem, "OrderPriority").ToString();

            if (priority == "Emergency")
            {
                // 👉 OrderPriority column index (adjust if needed)
                e.Row.Cells[3].ForeColor = System.Drawing.Color.Red;
                e.Row.Cells[3].Font.Bold = true;
            }
        }
    }
    void LoadOrdersByDate()
    {
        string query = @"
    SELECT o.OrderID, o.UserID, u.Name, o.OrderDate, o.OrderPriority,
           o.TotalAmount, o.PaymentMethod, o.PaymentStatus, o.OrderStatus
    FROM Orders o
    INNER JOIN Users u ON o.UserID = u.UserID
    WHERE o.OrderDate BETWEEN @from AND @to";

        query += " ORDER BY CASE WHEN o.OrderPriority = 'Emergency' THEN 0 ELSE 1 END, o.OrderDate DESC";
        SqlDataAdapter da = new SqlDataAdapter(query, con);

        da.SelectCommand.Parameters.AddWithValue("@from", txtFromDate.Text);
        da.SelectCommand.Parameters.AddWithValue("@to", txtToDate.Text + " 23:59:59");

        DataTable dt = new DataTable();
        da.Fill(dt);

        gvOrders.DataSource = dt;
        gvOrders.DataBind();
    }
    protected void btnDateFilter_Click(object sender, EventArgs e)
    {
        LoadOrdersByDate();
    }

    protected void btnDateReset_Click(object sender, EventArgs e)
    {
        txtFromDate.Text = "";
        txtToDate.Text = "";

        LoadOrders("All"); // existing method
    }
}