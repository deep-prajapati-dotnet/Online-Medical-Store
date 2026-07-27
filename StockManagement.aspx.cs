using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class StockManagement : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadStock();
        }
    }

    void LoadStock()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Medicines", con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvStock.DataSource = dt;
        gvStock.DataBind();
    }

    protected void gvStock_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        GridViewRow row = ((Button)e.CommandSource).NamingContainer as GridViewRow;
        TextBox txtQty = (TextBox)row.FindControl("txtQty");

        int qty = Convert.ToInt32(txtQty.Text);

        if (e.CommandName == "AddStock")
        {
            UpdateStock(id, qty, true);
        }
        else if (e.CommandName == "RemoveStock")
        {
            UpdateStock(id, qty, false);
        }
    }

    void UpdateStock(int id, int qty, bool isAdd)
    {
        string query = isAdd ?
            "UPDATE Medicines SET StockQty = StockQty + @qty WHERE MedicineID=@id" :
            "UPDATE Medicines SET StockQty = StockQty - @qty WHERE MedicineID=@id";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@qty", qty);
        cmd.Parameters.AddWithValue("@id", id);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadStock();
    }

    // 🔥 Low Stock Alert
    protected void gvStock_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            int stock = Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "StockQty"));

            Label lblAlert = (Label)e.Row.FindControl("lblAlert");

            if (lblAlert != null)
            {
                if (stock < 5)
                {
                    lblAlert.Text = "Out of Stock Soon";
                    lblAlert.BackColor = System.Drawing.Color.Red;
                    lblAlert.ForeColor = System.Drawing.Color.White;
                }
                else if (stock < 10)
                {
                    lblAlert.Text = "Low Stock";
                    lblAlert.BackColor = System.Drawing.Color.Orange;
                    lblAlert.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    lblAlert.Text = "In Stock";
                    lblAlert.ForeColor = System.Drawing.Color.Green;
                }
            }
        }
    }
}