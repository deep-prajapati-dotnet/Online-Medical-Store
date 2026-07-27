using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Data;

public partial class AdminDashboard : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    public int todayPercent = 0;
    public int monthPercent = 0;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserType"] == null || Session["UserType"].ToString() != "Admin")
            Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            LoadData();
            CheckNotifications();
        }
    }

    void LoadData()
    {
        con.Open();

        lblOrders.Text = new SqlCommand("SELECT COUNT(*) FROM Orders", con).ExecuteScalar().ToString();
        lblPending.Text = new SqlCommand("SELECT COUNT(*) FROM Orders WHERE OrderStatus='Pending'", con).ExecuteScalar().ToString();
        lblDelivered.Text = new SqlCommand("SELECT COUNT(*) FROM Orders WHERE OrderStatus='Delivered'", con).ExecuteScalar().ToString();
        lblRevenue.Text = new SqlCommand("SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentStatus='Paid'", con).ExecuteScalar().ToString();
        lblUsers.Text = new SqlCommand("SELECT COUNT(*) FROM Users", con).ExecuteScalar().ToString();
        lblMedicines.Text = new SqlCommand("SELECT COUNT(*) FROM Medicines", con).ExecuteScalar().ToString();
        lblLowStock.Text = new SqlCommand("SELECT COUNT(*) FROM Medicines WHERE StockQty < 10", con).ExecuteScalar().ToString();
        lblReturnTotal.Text=new SqlCommand("SELECT COUNT(*) FROM ReturnOrders WHERE Status='Pending'", con).ExecuteScalar().ToString();
        // Graph %
        todayPercent = Convert.ToInt32(new SqlCommand("SELECT ISNULL(SUM(TotalAmount),0)/100 FROM Orders WHERE CAST(OrderDate AS DATE)=CAST(GETDATE() AS DATE)", con).ExecuteScalar());
        monthPercent = Convert.ToInt32(new SqlCommand("SELECT ISNULL(SUM(TotalAmount),0)/100 FROM Orders WHERE MONTH(OrderDate)=MONTH(GETDATE())", con).ExecuteScalar());

        con.Close();
    }

    void CheckNotifications()
    {
        con.Open();

        int newOrders = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Orders WHERE OrderStatus='Pending'", con).ExecuteScalar());

        if (newOrders > 0)
        {
            pnlAlert.Visible = true;
            lblAlert.Text = newOrders + " new orders pending!";
        }

        // Emergency Orders
        int urgent = Convert.ToInt32(new SqlCommand("SELECT COUNT(*) FROM Orders WHERE OrderPriority='Emergency'", con).ExecuteScalar());

        if (urgent > 0)
        {
            pnlAlert.Visible = true;
            lblAlert.Text += " 🔴 " + urgent + " emergency orders!";
        }

        con.Close();
    }

    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Response.Redirect("Login.aspx");
    }
    protected void imgProfile_Click(object sender, ImageClickEventArgs e)
    {
        pnlProfile.Visible = !pnlProfile.Visible;

        if (pnlProfile.Visible)
        {
            LoadProfile();
        }
    }
    void LoadProfile()
    {
        SqlCommand cmd = new SqlCommand(
            "SELECT Name, Email, Password FROM Users WHERE UserID=@id", con);

        cmd.Parameters.AddWithValue("@id", Session["UserID"]);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            txtName.Text = dr["Name"].ToString();
            txtEmail.Text = dr["Email"].ToString();
            txtPassword.Text = dr["Password"].ToString();
        }

        con.Close();
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE Users SET Name=@n, Password=@p WHERE UserID=@id", con);

        cmd.Parameters.AddWithValue("@n", txtName.Text);
        cmd.Parameters.AddWithValue("@p", txtPassword.Text);
        cmd.Parameters.AddWithValue("@id", Session["UserID"]);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        lblProfileMsg.Text = "✔ Profile Updated Successfully";
    }
    void LoadGraph()
    {
        string query = @"
    SELECT 
        CONVERT(date, OrderDate) as Date,
        SUM(TotalAmount) as Total
    FROM Orders
    WHERE PaymentStatus = 'Paid'
    AND OrderDate BETWEEN @from AND @to
    GROUP BY CONVERT(date, OrderDate)
    ORDER BY Date";

        SqlDataAdapter da = new SqlDataAdapter(query, con);

        da.SelectCommand.Parameters.AddWithValue("@from", txtFrom.Text);
        da.SelectCommand.Parameters.AddWithValue("@to", txtTo.Text + " 23:59:59");

        DataTable dt = new DataTable();
        da.Fill(dt);

        // 🔥 ADD THIS (VERY IMPORTANT)
        if (!dt.Columns.Contains("Percent"))
            dt.Columns.Add("Percent", typeof(int));

        // 🔥 Find max
        decimal max = 0;
        foreach (DataRow row in dt.Rows)
        {
            decimal val = Convert.ToDecimal(row["Total"]);
            if (val > max) max = val;
        }

        // 🔥 Calculate %
        foreach (DataRow row in dt.Rows)
        {
            decimal val = Convert.ToDecimal(row["Total"]);
            int percent = max == 0 ? 0 : (int)((val / max) * 100);
            row["Percent"] = percent;
        }

        rptGraph.DataSource = dt;
        rptGraph.DataBind();
    }
    protected void btnFilterGraph_Click(object sender, EventArgs e)
    {
        LoadGraph();
    }
}