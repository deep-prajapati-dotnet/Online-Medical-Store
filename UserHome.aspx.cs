using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

public partial class UserHome : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            // first time login safety
            if (Session["CartSeen"] == null)
                Session["CartSeen"] = true;

            LoadUserInfo();
            LoadMedicines();
            LoadCartCount();
            LoadMainCategoryWithSub();
            CheckCartNotification();
        }
        
    }

  

    // ================= LOAD MEDICINES =================
    void LoadMedicines(string where = "")
    {
        string query = @"
SELECT m.MedicineID, m.MedicineName, m.Price, m.StockQty,
       mi.ImagePath, m.IsPrescriptionRequired,
       mc.MainCategoryName, sc.SubCategoryName,
       ISNULL(AVG(r.Rating),0) AS Rating
FROM Medicines m

INNER JOIN MainCategory mc ON m.MainCategoryID = mc.MainCategoryID
INNER JOIN SubCategory sc ON m.SubCategoryID = sc.SubCategoryID

LEFT JOIN MedicineImages mi 
    ON m.MedicineID = mi.MedicineID AND mi.IsPrimary = 1   -- 👈 Important

LEFT JOIN MedicineRatings r ON m.MedicineID = r.MedicineID

WHERE m.IsActive = 1 " + where + @"

GROUP BY m.MedicineID, m.MedicineName, m.Price, m.StockQty, 
         mi.ImagePath, m.IsPrescriptionRequired, 
         mc.MainCategoryName, sc.SubCategoryName";

        SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                rptMedicines.DataSource = dt;
                rptMedicines.DataBind();
    }

    // ================= DROPDOWNS =================
    void LoadMainCategoryWithSub()
    {
        SqlDataAdapter da = new SqlDataAdapter(
            "SELECT * FROM MainCategory WHERE IsActive=1", con);

        DataTable dt = new DataTable();
        da.Fill(dt);

        rptMainCategory.DataSource = dt;
        rptMainCategory.DataBind();
    }
    protected void rptMainCategory_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            int mainId = Convert.ToInt32(DataBinder.Eval(e.Item.DataItem, "MainCategoryID"));

            Repeater rptSub = (Repeater)e.Item.FindControl("rptSubCategory");

            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT * FROM SubCategory WHERE MainCategoryID=@mid AND IsActive=1", con);

            da.SelectCommand.Parameters.AddWithValue("@mid", mainId);

            DataTable dt = new DataTable();
            da.Fill(dt);

            rptSub.DataSource = dt;
            rptSub.DataBind();
        }
    }
    protected void rptSubCategory_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "SelectSub")
        {
            int subId = Convert.ToInt32(e.CommandArgument);

            LoadMedicines(" AND m.SubCategoryID=" + subId);
        }
    }

    // ================= SEARCH =================
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string text = txtSearch.Text.Trim();

        string filter = " AND (" +
                        "m.MedicineName LIKE '%" + text + "%' " +
                        "OR mc.MainCategoryName LIKE '%" + text + "%' " +
                        "OR sc.SubCategoryName LIKE '%" + text + "%')";

        LoadMedicines(filter);
    }

    protected void btnAll_Click(object sender, EventArgs e)
    {
        txtSearch.Text = "";
        LoadMedicines();
    }

    // ================= LOGOUT =================
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Login.aspx");
    }

    // ================= ADD TO CART =================
    protected void AddToCart_Command(object sender, CommandEventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx");
            return;
        }

        int medicineId = Convert.ToInt32(e.CommandArgument);
        int userId = Convert.ToInt32(Session["UserID"]);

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
        con.Close();

        // 🔴 notification ON
        Session["CartSeen"] = false;

        lblMsg.ForeColor = System.Drawing.Color.Green;
        lblMsg.Text = "✔ Medicine added to cart successfully";

        LoadCartCount();
        CheckCartNotification();
    }

    // ================= CART COUNT =================
    void LoadCartCount()
    {
        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT ISNULL(SUM(Quantity),0) FROM Cart WHERE UserID=@uid", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            con.Open();

            int count = Convert.ToInt32(cmd.ExecuteScalar());
            lblCartCount.Text = count > 0 ? count.ToString() : "";
        }
    }

    protected void imgMyOrders_Click(object sender, ImageClickEventArgs e)
    {
        Response.Redirect("MyOrders.aspx");
    }


    // ================= CART NOTIFICATION =================
    void CheckCartNotification()
    {
        if (Session["CartSeen"] == null || (bool)Session["CartSeen"] == false)
        {
            lblCartCount.Visible = true;   // 🔴 show badge
        }
        else
        {
            lblCartCount.Visible = false;  // ❌ hide badge
        }

    }
    void LoadUserInfo()
    {
        SqlCommand cmd = new SqlCommand(
            "SELECT Name, Email FROM Users WHERE UserID=@uid", con);

        cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            string Name = dr["Name"].ToString();

            lblUserName.Text = Name;
            lblUserEmail.Text = dr["Email"].ToString();

            lblInitials.Text = GetInitials(Name);   // ADD THIS ✔
        }

        con.Close();
    }
    public string GetInitials(string Name)
    {
        if (string.IsNullOrWhiteSpace(Name))
            return "";

        string[] parts = Name.Trim().Split(' ');

        if (parts.Length == 1)
        {
            string name = parts[0];
            if (name.Length >= 2)
                return (name[0].ToString() + name[name.Length - 1].ToString()).ToUpper();

            return name[0].ToString().ToUpper();
        }
        else
        {
            return (parts[0][0].ToString() + parts[parts.Length - 1][0].ToString()).ToUpper();
        }
    }
    protected void rptMedicines_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            double avg = Convert.ToDouble(DataBinder.Eval(e.Item.DataItem, "Rating"));
            int rating = Convert.ToInt32(Math.Round(avg, 0));

            Image[] stars = {
            (Image)e.Item.FindControl("imgStar1"),
            (Image)e.Item.FindControl("imgStar2"),
            (Image)e.Item.FindControl("imgStar3"),
            (Image)e.Item.FindControl("imgStar4"),
            (Image)e.Item.FindControl("imgStar5")
        };

            for (int i = 0; i < 5; i++)
                stars[i].ImageUrl = (i < rating) ? "ExtraImages/star.png" : "ExtraImages/star_empty.png";
        }
    }

}
