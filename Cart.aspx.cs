using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class Cart : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
            Response.Redirect("Login.aspx");

        
        if (!IsPostBack)
        {
            LoadCart();

            Session["CartSeen"] = true;
        }
           
    }

    // ================= LOAD CART =================
    void LoadCart()
    {
        int userId = Convert.ToInt32(Session["UserID"]);

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(@"
                SELECT c.CartID, m.MedicineName, m.Price, c.Quantity
                FROM Cart c
                INNER JOIN Medicines m ON c.MedicineID = m.MedicineID
                WHERE c.UserID=@uid", con);

            da.SelectCommand.Parameters.AddWithValue("@uid", userId);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvCart.DataSource = dt;
            gvCart.DataBind();

            if (dt.Rows.Count == 0)
            {
                pnlSummary.Visible = false;
                btnPlaceOrder.Visible = false;
                return;
            }

            decimal subTotal = 0;
            foreach (DataRow row in dt.Rows)
            {
                subTotal += Convert.ToDecimal(row["Price"]) *
                            Convert.ToInt32(row["Quantity"]);
            }

            decimal deliveryCharge = subTotal >= 500 ? 0 : 30;

            lblSubTotal.Text = subTotal.ToString("0.00");
            lblDelivery.Text = deliveryCharge.ToString("0.00");
            lblTotal.Text = (subTotal + deliveryCharge).ToString("0.00");

            pnlSummary.Visible = true;
            btnPlaceOrder.Visible = true;
        }
    }

    // ================= CART ACTIONS =================
    protected void gvCart_RowCommand(object sender,
        System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        int cartId = Convert.ToInt32(e.CommandArgument);

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            if (e.CommandName == "Plus")
            {
                SqlCommand cmd = new SqlCommand(
                    "UPDATE Cart SET Quantity = Quantity + 1 WHERE CartID=@cid", con);
                cmd.Parameters.AddWithValue("@cid", cartId);
                cmd.ExecuteNonQuery();
            }
            else if (e.CommandName == "Minus")
            {
                SqlCommand cmd = new SqlCommand(@"
                    UPDATE Cart SET Quantity = Quantity - 1
                    WHERE CartID=@cid AND Quantity > 1", con);
                cmd.Parameters.AddWithValue("@cid", cartId);
                cmd.ExecuteNonQuery();
            }
            else if (e.CommandName == "Remove")
            {
                SqlCommand cmd = new SqlCommand(
                    "DELETE FROM Cart WHERE CartID=@cid", con);
                cmd.Parameters.AddWithValue("@cid", cartId);
                cmd.ExecuteNonQuery();
            }
        }

        LoadCart();
    }

    // ================= CHECKOUT =================
    protected void btnPlaceOrder_Click(object sender, EventArgs e)
    {
        // ✔ Real e-commerce behavior
        // Cart → Checkout only
        Response.Redirect("PlaceOrder.aspx?from=cart");
    }
}
