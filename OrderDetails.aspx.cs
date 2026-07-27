using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class OrderDetails : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
            Response.Redirect("Login.aspx");

        if (Request.QueryString["oid"] == null)
            Response.Redirect("MyOrders.aspx");

        if (!IsPostBack)
        {
            LoadOrderInfo();
            LoadOrderMedicines();
        }
    }

    // ================= ORDER HEADER =================
    void LoadOrderInfo()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT OrderID, OrderDate, OrderPriority, OrderStatus, TotalAmount
                FROM Orders
                WHERE OrderID=@oid AND UserID=@uid", con);

            cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"]);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                lblOrderID.Text = dr["OrderID"].ToString();
                lblOrderDate.Text = Convert.ToDateTime(dr["OrderDate"]).ToString("dd-MMM-yyyy");
                lblOrderType.Text = dr["OrderPriority"].ToString();
                lblStatus.Text = dr["OrderStatus"].ToString();
                lblTotal.Text = Convert.ToDecimal(dr["TotalAmount"]).ToString("0.00");
            }
        }
    }

    // ================= LOAD ORDER MEDICINES =================
    void LoadOrderMedicines()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(@"
                SELECT 
                    od.MedicineID,
                    m.MedicineName,
                    m.ImagePath,
                    od.Quantity,
                    od.Price,
                    (od.Quantity * od.Price) AS TotalPrice,
                    m.IsPrescriptionRequired
                FROM OrderDetails od
                INNER JOIN Medicines m ON od.MedicineID = m.MedicineID
                WHERE od.OrderID=@oid", con);

            da.SelectCommand.Parameters.AddWithValue("@oid", Request.QueryString["oid"]);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvOrderDetails.DataSource = dt;
            gvOrderDetails.DataBind();
        }
    }

    // ================= SHOW RETURN BUTTON ONLY IF DELIVERED =================
    protected void gvOrderDetails_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            Button btn = (Button)e.Row.FindControl("btnReturn");

            // Only enable button if Delivered
            if (lblStatus.Text.Trim() == "Delivered")
            {
                btn.Enabled = true;
                btn.BackColor = System.Drawing.ColorTranslator.FromHtml("#ffcccb");
                btn.ForeColor = System.Drawing.Color.Black;
            }
            else
            {
                btn.Enabled = false;
                btn.BackColor = System.Drawing.Color.LightGray; // disabled look
                btn.ForeColor = System.Drawing.Color.DarkGray;
            }
        }
    }

    // ================= RETURN BUTTON CLICK =================
    protected void gvOrderDetails_RowCommand(object sender, CommandEventArgs e)
    {
        if (e.CommandName == "ReturnItem")
        {
            string[] data = e.CommandArgument.ToString().Split('|');

            int medicineId = Convert.ToInt32(data[0]);
            int qty = Convert.ToInt32(data[1]);
            int orderId = Convert.ToInt32(lblOrderID.Text);

            Response.Redirect("ReturnRequest.aspx?oid=" + orderId +
                              "&mid=" + medicineId +
                              "&qty=" + qty);
        }
    }
    protected void btnPrint_Click(object sender, EventArgs e)
    {
        string oid = Request.QueryString["oid"];
        Response.Redirect("OrderSlip.aspx?oid=" + oid);
    }
}