using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ManageUser : System.Web.UI.Page
{
    
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadUsers();
        }
    }

    void LoadUsers()
    {
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Users", con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvUsers.DataSource = dt;
        gvUsers.DataBind();
    }

    protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "Block")
        {
            UpdateUser(id, false);
        }
        else if (e.CommandName == "Unblock")
        {
            UpdateUser(id, true);
        }
    }

    void UpdateUser(int userID, bool status)
    {
        SqlCommand cmd = new SqlCommand(
            "UPDATE Users SET IsActive=@status WHERE UserID=@id", con);

        cmd.Parameters.AddWithValue("@status", status);
        cmd.Parameters.AddWithValue("@id", userID);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();

        LoadUsers();
    }

    // 🔥 Dynamic Button Control
    protected void gvUsers_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            bool isActive = Convert.ToBoolean(DataBinder.Eval(e.Row.DataItem, "IsActive"));

            Button btnBlock = (Button)e.Row.FindControl("btnBlock");
            Button btnUnblock = (Button)e.Row.FindControl("btnUnblock");

            if (isActive)
            {
                btnBlock.Visible = true;
                btnUnblock.Visible = false;
            }
            else
            {
                btnBlock.Visible = false;
                btnUnblock.Visible = true;
            }
        }
    }
}