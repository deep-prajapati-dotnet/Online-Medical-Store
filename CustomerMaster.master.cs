using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

public partial class CustomerMaster : System.Web.UI.MasterPage
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // first time login safety
            if (Session["CartSeen"] == null)
                Session["CartSeen"] = true;

            LoadUserInfo();
            LoadCartCount();
            CheckCartNotification();
        }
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
   
    // ================= LOGOUT =================
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Clear();
        Session.Abandon();
        Response.Redirect("Login.aspx");
    }
}
