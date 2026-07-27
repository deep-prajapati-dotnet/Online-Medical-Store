using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class ChangePassword : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
    }

    protected void btnChange_Click(object sender, EventArgs e)
    {
        if (txtNewPass.Text != txtConfirmPass.Text)
        {
            lblMsg.Text = "❌ New Password and Confirm Password do not match!";
            return;
        }

        SqlCommand cmd = new SqlCommand(
            "SELECT Password FROM Users WHERE UserID=@uid", con);
        cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

        con.Open();
        string oldPass = Convert.ToString(cmd.ExecuteScalar());
        con.Close();

        if (oldPass != txtOldPass.Text)
        {
            lblMsg.Text = "❌ Old password is incorrect!";
            return;
        }

        SqlCommand cmd2 = new SqlCommand(
            "UPDATE Users SET Password=@new WHERE UserID=@uid", con);
        cmd2.Parameters.AddWithValue("@new", txtNewPass.Text);
        cmd2.Parameters.AddWithValue("@uid", Session["UserID"]);

        con.Open();
        cmd2.ExecuteNonQuery();
        con.Close();

        lblMsg.ForeColor = System.Drawing.Color.Green;
        lblMsg.Text = "✔ Password updated successfully!";
    }
}
