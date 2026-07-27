using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class SalesReport : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            txtFrom.Text = DateTime.Now.AddDays(-7).ToString("yyyy-MM-dd");
            txtTo.Text = DateTime.Now.ToString("yyyy-MM-dd");

            LoadData();
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadData();
    }

    void LoadData()
    {
        LoadSummary();
        LoadTable();
        LoadGraph();
    }

    // 🔥 SUMMARY
    void LoadSummary()
    {
        string from = txtFrom.Text;
        string to = txtTo.Text + " 23:59:59";

        con.Open();

        // 🔥 FILTER VALUES
        string method = ddlMethod.SelectedValue;
        string status = ddlPayStatus.SelectedValue;

        // 🟢 TOTAL SALES (always Paid only)
        string totalQuery = "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentStatus='Paid' AND OrderDate BETWEEN @f AND @t";

        if (method != "All")
            totalQuery += " AND PaymentMethod=@method";

        SqlCommand cmd1 = new SqlCommand(totalQuery, con);
        cmd1.Parameters.AddWithValue("@f", from);
        cmd1.Parameters.AddWithValue("@t", to);

        if (method != "All")
            cmd1.Parameters.AddWithValue("@method", method);

        // 🟢 FILTER TEXT
        string filterText = "";

        if (method == "UPI")
        {
            filterText = "(UPI)";
        }
        else if (method == "COD")
        {
            filterText = "(COD)";
        }
        else
        {
            filterText = "(UPI + COD)";
        }

        // 🟢 FINAL SET
        lblTotal.Text = filterText + "<br/>₹ " + cmd1.ExecuteScalar().ToString();


        // 🟢 UPI (always Paid)
        string upiQuery = "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentMethod='UPI' AND PaymentStatus='Paid' AND OrderDate BETWEEN @f AND @t";

        SqlCommand cmd2 = new SqlCommand(upiQuery, con);
        cmd2.Parameters.AddWithValue("@f", from);
        cmd2.Parameters.AddWithValue("@t", to);

        lblUPI.Text = "₹ " + cmd2.ExecuteScalar().ToString();


        // 🟢 COD PAID
        string codQuery = "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentMethod='COD' AND PaymentStatus='Paid' AND OrderDate BETWEEN @f AND @t";

        SqlCommand cmd3 = new SqlCommand(codQuery, con);
        cmd3.Parameters.AddWithValue("@f", from);
        cmd3.Parameters.AddWithValue("@t", to);

        lblCOD.Text = "₹ " + cmd3.ExecuteScalar().ToString();


        // 🟢 COD PENDING
        string pendingQuery = "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentMethod='COD' AND PaymentStatus='Pending' AND OrderDate BETWEEN @f AND @t";

        SqlCommand cmd4 = new SqlCommand(pendingQuery, con);
        cmd4.Parameters.AddWithValue("@f", from);
        cmd4.Parameters.AddWithValue("@t", to);

        lblPending.Text = "₹ " + cmd4.ExecuteScalar().ToString();


        // 🟢 RETURNS (COUNT)
        SqlCommand cmd5 = new SqlCommand(
        "SELECT COUNT(*) FROM ReturnOrders WHERE RequestDate BETWEEN @f AND @t", con);

        cmd5.Parameters.AddWithValue("@f", from);
        cmd5.Parameters.AddWithValue("@t", to);

        lblReturn.Text = cmd5.ExecuteScalar().ToString() + " Orders";

        con.Close();
    }

    // 🔥 TABLE
    void LoadTable()
    {
        string query = @"
    SELECT OrderID, OrderDate, PaymentMethod, PaymentStatus, TotalAmount, OrderStatus
    FROM Orders
    WHERE 1=1
    AND OrderDate BETWEEN @f AND @t";

        if (ddlMethod.SelectedValue != "All")
        {
            query += " AND PaymentMethod = @method";
        }

        if (ddlPayStatus.SelectedValue != "All")
        {
            query += " AND PaymentStatus = @status";
        }

        SqlDataAdapter da = new SqlDataAdapter(query, con);

        da.SelectCommand.Parameters.AddWithValue("@f", txtFrom.Text);
        da.SelectCommand.Parameters.AddWithValue("@t", txtTo.Text + " 23:59:59");

        if (ddlMethod.SelectedValue != "All")
            da.SelectCommand.Parameters.AddWithValue("@method", ddlMethod.SelectedValue);

        if (ddlPayStatus.SelectedValue != "All")
            da.SelectCommand.Parameters.AddWithValue("@status", ddlPayStatus.SelectedValue);

        DataTable dt = new DataTable();
        da.Fill(dt);

        gvReport.DataSource = dt;
        gvReport.DataBind();
    }

    // 🔥 GRAPH
    void LoadGraph()
    {
        // 🔥 FILTER LOGIC
        string methodFilter = "";
        string statusFilter = "";

        if (ddlMethod.SelectedValue != "All")
            methodFilter = " AND PaymentMethod = @method";

        if (ddlPayStatus.SelectedValue != "All")
            statusFilter = " AND PaymentStatus = @status";

        // 🔥 QUERY
        string query = @"
    SELECT CONVERT(date, OrderDate) as Date,
           SUM(TotalAmount) as Total
    FROM Orders
    WHERE OrderDate BETWEEN @f AND @t"
        + methodFilter + statusFilter + @"
    GROUP BY CONVERT(date, OrderDate)
    ORDER BY Date";

        SqlDataAdapter da = new SqlDataAdapter(query, con);

        da.SelectCommand.Parameters.AddWithValue("@f", txtFrom.Text);
        da.SelectCommand.Parameters.AddWithValue("@t", txtTo.Text + " 23:59:59");

        // 🔥 PARAMETERS ADD
        if (ddlMethod.SelectedValue != "All")
            da.SelectCommand.Parameters.AddWithValue("@method", ddlMethod.SelectedValue);

        if (ddlPayStatus.SelectedValue != "All")
            da.SelectCommand.Parameters.AddWithValue("@status", ddlPayStatus.SelectedValue);

        DataTable dt = new DataTable();
        da.Fill(dt);

        // 🔥 Percent calc
        dt.Columns.Add("Percent");

        decimal max = 0;
        foreach (DataRow r in dt.Rows)
        {
            decimal val = r["Total"] == DBNull.Value ? 0 : Convert.ToDecimal(r["Total"]);
            if (val > max) max = val;
        }

        foreach (DataRow r in dt.Rows)
        {
            decimal val = r["Total"] == DBNull.Value ? 0 : Convert.ToDecimal(r["Total"]);
            r["Percent"] = max == 0 ? 0 : (int)((val / max) * 100);
        }

        rptGraph.DataSource = dt;
        rptGraph.DataBind();
    }
}