using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;


public partial class ReturnRequest : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["oid"] == null ||
                Request.QueryString["mid"] == null ||
                Request.QueryString["qty"] == null)
            {
                Response.Redirect("MyOrders.aspx");
            }

            LoadDetails();
        }
    }

    void LoadDetails()
    {
        lblOrderID.Text = Request.QueryString["oid"];
        lblQty.Text = Request.QueryString["qty"];

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT MedicineName FROM Medicines WHERE MedicineID=@mid", con);

            cmd.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);
            con.Open();

            lblMedicine.Text = cmd.ExecuteScalar().ToString();

            // 🔥 EXTRA CODE (image path ke liye)
            SqlCommand cmdImg = new SqlCommand(
                "SELECT ImagePath FROM Medicines WHERE MedicineID=@mid", con);

            cmdImg.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);

            object result = cmdImg.ExecuteScalar();

            string imgPath = "";
            if (result != null)
            {
                imgPath = result.ToString();
            }

            // 👉 Variable me aa gaya
            ViewState["ImgPath"] = imgPath;
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (ddlReason.SelectedIndex == 0)
        {
            lblMsg.ForeColor = System.Drawing.Color.Red;
            lblMsg.Text = "Please select a valid reason.";
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
INSERT INTO ReturnOrders (OrderID, MedicineID, UserID, Qty, Reason, Comments, RequestDate, Status,ImagePath)
VALUES (@oid, @mid, @uid, @qty, @reason, @comment, GETDATE(), 'Pending',@img)", con);

            cmd.Parameters.AddWithValue("@oid", Request.QueryString["oid"]);
            cmd.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            cmd.Parameters.AddWithValue("@qty", Request.QueryString["qty"]);
            cmd.Parameters.AddWithValue("@reason", ddlReason.SelectedValue);
            cmd.Parameters.AddWithValue("@comment", txtComment.Text);
            cmd.Parameters.AddWithValue("@img", ViewState["ImgPath"].ToString());

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMsg.ForeColor = System.Drawing.Color.Green;
        lblMsg.Text = "✔ Return request submitted successfully!";
    }
}