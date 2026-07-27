using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

public partial class ViewDetails : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.QueryString["mid"] == null)
            Response.Redirect("UserHome.aspx");

        if (!IsPostBack)
        {
            LoadMedicine();
            LoadImages();
            LoadRatingSummary();
           
            CheckUserPurchased();
            LoadReviews();
        }
    }

    void LoadMedicine()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT * FROM Medicines WHERE MedicineID=@mid", con);

            cmd.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblName.Text = dr["MedicineName"].ToString();
                lblPrice.Text = dr["Price"].ToString();
                lblStock.Text = dr["StockQty"].ToString();
                lblDesc.Text = dr["Description"].ToString();
                lblPrescription.Text = dr["IsPrescriptionRequired"].ToString();
            }
        }
    }

    void LoadImages()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT ImagePath FROM MedicineImages WHERE MedicineID=@mid ORDER BY IsPrimary DESC", con);

            da.SelectCommand.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);

            DataTable dt = new DataTable();
            da.Fill(dt);

            rptImages.DataSource = dt;
            rptImages.DataBind();
        }
    }

    protected void AddToCart_Command(object sender, CommandEventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        // 🔴 MedicineID URL se lo (SAFE)
        if (Request.QueryString["mid"] == null)
        {
            lblMsg.Text = "Invalid medicine";
            return;
        }

        int medicineId = Convert.ToInt32(Request.QueryString["mid"]);
        int userId = Convert.ToInt32(Session["UserID"]);

        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
IF EXISTS (SELECT 1 FROM Cart WHERE UserID=@uid AND MedicineID=@mid)
    UPDATE Cart 
    SET Quantity = Quantity + 1
    WHERE UserID=@uid AND MedicineID=@mid
ELSE
    INSERT INTO Cart(UserID, MedicineID, Quantity, Price)
    SELECT @uid, MedicineID, 1, Price
    FROM Medicines
    WHERE MedicineID=@mid", con);

            cmd.Parameters.AddWithValue("@uid", userId);
            cmd.Parameters.AddWithValue("@mid", medicineId);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        // 🔔 Cart notification ON
        Session["CartSeen"] = false;

        lblMsg.ForeColor = System.Drawing.Color.Green;
        lblMsg.Text = "✔ Medicine added to cart successfully";
    }


    protected void btnBuy_Click(object sender, EventArgs e)
    {
        Response.Redirect("PlaceOrder.aspx?mid=" + Request.QueryString["mid"]);
    }
    void CheckUserPurchased()
    {
        if (Session["UserID"] == null)
        {
            pnlWriteReview.Visible = false;
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
SELECT COUNT(*) FROM OrderDetails od
JOIN Orders o ON od.OrderID = o.OrderID
WHERE o.UserID=@uid AND od.MedicineID=@mid", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            cmd.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);

            con.Open();
            int count = Convert.ToInt32(cmd.ExecuteScalar());

            pnlWriteReview.Visible = count > 0; // ⭐ only purchased users can rate
        }
    }

    // ⭐ LOAD SUMMARY
    void LoadRatingSummary()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(@"
        SELECT Rating, COUNT(*) AS Count
        FROM MedicineRatings
        WHERE MedicineID=@mid
        GROUP BY Rating
        ORDER BY Rating DESC", con);

            da.SelectCommand.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);

            DataTable dt = new DataTable();
            da.Fill(dt);

            int total = 0;
            foreach (DataRow r in dt.Rows)
                total += Convert.ToInt32(r["Count"]);

            lblTotalReviews.Text = total.ToString();

            // ⭐ AVG Rating Fix
            if (total > 0)
            {
                SqlCommand avgCmd = new SqlCommand(
                    "SELECT AVG(Rating) FROM MedicineRatings WHERE MedicineID=@mid", con);

                avgCmd.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);

                if (con.State == ConnectionState.Closed)
                    con.Open();

                double avg = Convert.ToDouble(avgCmd.ExecuteScalar());
                lblAvgRating.Text = avg.ToString("0.0");
            }

            // ⭐ Rating Bars
            DataTable bars = new DataTable();
            bars.Columns.Add("Star");
            bars.Columns.Add("Count");
            bars.Columns.Add("Percent");

            for (int i = 5; i >= 1; i--)
            {
                int c = 0;
                DataRow[] row = dt.Select("Rating=" + i);
                if (row.Length > 0) c = Convert.ToInt32(row[0]["Count"]);

                int percent = (total == 0) ? 0 : (c * 100 / total);

                bars.Rows.Add(i, c, percent);
            }

            rptRatingBars.DataSource = bars;
            rptRatingBars.DataBind();
        }
    }

    // ⭐ LOAD USER REVIEWS
    void LoadReviews()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT Rating, Review, RatingDate FROM MedicineRatings WHERE MedicineID=@mid ORDER BY RatingDate DESC", con);

            da.SelectCommand.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);

            DataTable dt = new DataTable();
            da.Fill(dt);

            rptReviews.DataSource = dt;
            rptReviews.DataBind();
        }
    }

    // ⭐ SUBMIT REVIEW
    protected void btnSubmitReview_Click(object sender, EventArgs e)
    {
        if (ratingStars.SelectedValue == "")
        {
            lblReviewMsg.Text = "Select a rating";
            lblReviewMsg.ForeColor = System.Drawing.Color.Red;
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
INSERT INTO MedicineRatings(MedicineID, UserID, Rating, Review, RatingDate)
VALUES(@mid, @uid, @rating, @review, GETDATE())", con);

            cmd.Parameters.AddWithValue("@mid", Request.QueryString["mid"]);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            cmd.Parameters.AddWithValue("@rating", ratingStars.SelectedValue);
            cmd.Parameters.AddWithValue("@review", txtReview.Text);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblReviewMsg.Text = "Review submitted!";
        lblReviewMsg.ForeColor = System.Drawing.Color.Green;

        LoadRatingSummary();
        LoadReviews();
    }
    protected void btnToggleReviews_Click(object sender, EventArgs e)
    {
        pnlReviews.Visible = !pnlReviews.Visible;

        if (pnlReviews.Visible)
            btnToggleReviews.Text = "Hide Reviews";
        else
            btnToggleReviews.Text = "Show Reviews";
    }
   
}
