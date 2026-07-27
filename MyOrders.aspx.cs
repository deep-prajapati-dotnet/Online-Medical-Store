using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class MyOrders : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
            Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            LoadOrders();
        }
    }

    // ================= LOAD ORDERS =================
    void LoadOrders()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(@"
                SELECT OrderID, OrderDate, OrderPriority,
                       OrderStatus, TotalAmount
                FROM Orders
                WHERE UserID = @uid
                ORDER BY OrderDate DESC", con);

            da.SelectCommand.Parameters.AddWithValue("@uid", Session["UserID"]);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvOrders.DataSource = dt;
            gvOrders.DataBind();

            if (dt.Rows.Count == 0)
            {
                lblMsg.Text = "No orders found.";
                lblMsg.ForeColor = System.Drawing.Color.Gray;
            }
            else
            {
                lblMsg.Text = "";
            }
        }
    }

    // ================= GRID COMMAND =================
    protected void gvOrders_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        if (e.CommandName == "CancelOrder")
        {
            int orderId = Convert.ToInt32(e.CommandArgument);
            CancelOrder(orderId);

            lblMsg.Text = "❌ Order cancelled successfully";
            lblMsg.ForeColor = System.Drawing.Color.Red;

            LoadOrders();
        }
    }

    // ================= CANCEL ORDER =================
    void CancelOrder(int orderId)
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                UPDATE Orders
                SET OrderStatus = 'Cancelled'
                WHERE OrderID = @oid
                  AND UserID = @uid
                  AND OrderStatus = 'Pending' OR OrderStatus = 'Confirmed'", con);

            cmd.Parameters.AddWithValue("@oid", orderId);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            con.Open();
            cmd.ExecuteNonQuery();
        }
    }
}
