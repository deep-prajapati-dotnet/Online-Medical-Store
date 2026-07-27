using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class AdminSideOrderDetails : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["oid"] != null)
            {
                int orderID = Convert.ToInt32(Request.QueryString["oid"]);
                LoadOrder(orderID);
                LoadOrderItems(orderID);
            }
        }
    }

    void LoadOrder(int orderID)
    {
        string query = @"
        SELECT o.OrderID, o.OrderDate, o.OrderStatus, o.PaymentMethod,
               u.Name, u.Mobile, u.Address
        FROM Orders o
        INNER JOIN Users u ON o.UserID = u.UserID
        WHERE o.OrderID=@id";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@id", orderID);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            lblOrderID.Text = dr["OrderID"].ToString();
            lblDate.Text = dr["OrderDate"].ToString();
            lblStatus.Text = dr["OrderStatus"].ToString();
            lblPayment.Text = dr["PaymentMethod"].ToString();

            lblName.Text = dr["Name"].ToString();
            lblMobile.Text = dr["Mobile"].ToString();
            lblAddress.Text = dr["Address"].ToString();
        }

        con.Close();
    }

    void LoadOrderItems(int orderID)
    {
        string query = @"
        SELECT m.MedicineName, od.Quantity, od.Price, od.TotalPrice
        FROM OrderDetails od
        INNER JOIN Medicines m ON od.MedicineID = m.MedicineID
        WHERE od.OrderID=@id";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@id", orderID);

        DataTable dt = new DataTable();
        da.Fill(dt);

        gvDetails.DataSource = dt;
        gvDetails.DataBind();
    }
}