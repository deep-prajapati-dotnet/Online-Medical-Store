using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class ManagePayments : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        LoadPayments();
    }

    void LoadPayments()
    {
        string from = txtFrom.Text;
        string to = txtTo.Text;
        string type = ddlType.SelectedValue;

        string query = @"
        SELECT o.OrderID, u.Name, o.TotalAmount,
               o.PaymentMethod, o.PaymentStatus
        FROM Orders o
        INNER JOIN Users u ON o.UserID = u.UserID
        WHERE o.OrderDate >= @f AND o.OrderDate < DATEADD(day, 1, @t)";

        if (type != "All")
        {
            query += " AND o.PaymentMethod=@type";
        }

        SqlDataAdapter da = new SqlDataAdapter(query, con);
        da.SelectCommand.Parameters.AddWithValue("@f", from);
        da.SelectCommand.Parameters.AddWithValue("@t", to);

        if (type != "All")
            da.SelectCommand.Parameters.AddWithValue("@type", type);

        DataTable dt = new DataTable();
        da.Fill(dt);

        gvPayments.DataSource = dt;
        gvPayments.DataBind();

        // Summary
        con.Open();

        lblOnline.Text = new SqlCommand(
            "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentMethod='UPI'", con)
            .ExecuteScalar().ToString();

        lblCOD.Text = new SqlCommand(
            "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentMethod='COD' AND PaymentStatus='Paid'", con)
            .ExecuteScalar().ToString();

        lblPendingCOD.Text = new SqlCommand(
            "SELECT ISNULL(SUM(TotalAmount),0) FROM Orders WHERE PaymentMethod='COD' AND PaymentStatus='Pending'", con)
            .ExecuteScalar().ToString();

        con.Close();
    }

    protected void gvPayments_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
    {
        if (e.CommandName == "MarkPaid")
        {
            int id = Convert.ToInt32(e.CommandArgument);

            SqlCommand cmd = new SqlCommand(
                "UPDATE Orders SET PaymentStatus='Paid' WHERE OrderID=@id", con);

            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            LoadPayments();
        }
    }
}