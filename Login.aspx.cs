using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;
        SqlConnection con = new SqlConnection(cs);

        
        string query = "SELECT UserID, UserType, IsActive FROM Users WHERE Email=@Email AND Password=@Password";
        SqlCommand cmd = new SqlCommand(query, con);

        cmd.Parameters.AddWithValue("@Email", txtEmail.Text);
        cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            bool isActive = Convert.ToBoolean(dr["IsActive"]);

            if (isActive) // ✅ Only active users allowed
            {
                // Session create
                Session["UserID"] = dr["UserID"].ToString();
                Session["UserType"] = dr["UserType"].ToString();

                // Redirect based on role
                if (dr["UserType"].ToString() == "Admin")
                {
                    Response.Redirect("AdminDashboard.aspx");
                }
                else
                {
                    Response.Redirect("UserHome.aspx");
                }
            }
            else
            {
                // ❌ Blocked user
                lblMsg.Text = "Your account is blocked by admin!";
            }
        }
        else
        {
            lblMsg.Text = "Invalid Email or Password";
        }

        con.Close();
    }
}