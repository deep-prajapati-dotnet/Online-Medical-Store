using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Data;

public partial class AdminMaster : System.Web.UI.MasterPage
{
    SqlConnection con = new SqlConnection(
       ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);
    protected void Page_Load(object sender, EventArgs e)
    {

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
}
