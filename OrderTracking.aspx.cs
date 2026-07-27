using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class OrderTracking : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
            Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            if (Request.QueryString["oid"] == null)
            {
                lblMsg.Text = "Invalid order.";
                return;
            }

            LoadTracking();
        }
    }

    void LoadTracking()
    {
        int orderId = Convert.ToInt32(Request.QueryString["oid"]);

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT OrderStatus, OrderDate
                FROM Orders
                WHERE OrderID=@oid AND UserID=@uid", con);

            cmd.Parameters.AddWithValue("@oid", orderId);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                string status = dr["OrderStatus"].ToString();

                lblOrderInfo.Text = "Order ID: " + orderId +
                                    " | Current Status: " + status;

                ApplyTracking(status);
            }
            else
            {
                lblMsg.Text = "Order not found.";
            }
        }
    }

    // 🔥 MAIN LOGIC
    void ApplyTracking(string status)
    {
        int step = GetStepNumber(status);

        // ❌ Cancel Case
        if (step == -1)
        {
            stepPlaced.Attributes["class"] = "step cancelled";
            stepPlaced.InnerText = "❌ Order Cancelled";

            stepPacked.Visible = false;
            stepShipped.Visible = false;
            stepDelivered.Visible = false;
            return;
        }

        // ✅ Activate steps based on number
        if (step >= 1)
            stepPlaced.Attributes["class"] += " active";

        if (step >= 2)
            stepPacked.Attributes["class"] += " active";

        if (step >= 3)
            stepShipped.Attributes["class"] += " active";

        if (step >= 4)
            stepDelivered.Attributes["class"] += " active";
    }

    // 🔥 STATUS MAPPING FUNCTION
    int GetStepNumber(string status)
    {
        switch (status.ToLower())
        {
            case "placed":
                return 1;

            case "packed":
                return 2;

            case "shipped":
                return 3;

            case "delivered":
                return 4;

            case "cancelled":
                return -1;

            default:
                return 1; // fallback safety
        }
    }
}