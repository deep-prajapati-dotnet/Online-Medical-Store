using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class OrderSlip : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["oid"] != null)
            {
                int orderId = Convert.ToInt32(Request.QueryString["oid"]);

                LoadOrderInfo(orderId);
                LoadOrderMedicines(orderId);
            }
        }
    }

    // ================= ORDER BASIC INFO =================
    void LoadOrderInfo(int orderId)
    {
        SqlCommand cmd = new SqlCommand(@"
        SELECT o.OrderID,o.OrderDate,o.TotalAmount,o.PaymentMethod,
               u.Name,u.Email
        FROM Orders o
        INNER JOIN Users u ON o.UserID = u.UserID
        WHERE o.OrderID=@oid", con);

        cmd.Parameters.AddWithValue("@oid", orderId);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            lblOrderID.Text = dr["OrderID"].ToString();
            lblOrderDate.Text = Convert.ToDateTime(dr["OrderDate"]).ToString("dd-MM-yyyy");

            lblCustomer.Text = dr["Name"].ToString();
            lblEmail.Text = dr["Email"].ToString();

            lblPayment.Text = dr["PaymentMethod"].ToString();
            lblTotal.Text = dr["TotalAmount"].ToString();
        }

        con.Close();
    }

    // ================= ORDER MEDICINES =================
    void LoadOrderMedicines(int orderId)
    {
        SqlDataAdapter da = new SqlDataAdapter(@"
        SELECT m.MedicineName,
               od.Quantity,
               od.Price,
               (od.Quantity * od.Price) AS Total
        FROM OrderDetails od
        INNER JOIN Medicines m ON od.MedicineID = m.MedicineID
        WHERE od.OrderID=@oid", con);

        da.SelectCommand.Parameters.AddWithValue("@oid", orderId);

        DataTable dt = new DataTable();
        da.Fill(dt);

        gvSlip.DataSource = dt;
        gvSlip.DataBind();
    }
}