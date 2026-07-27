using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class EditAddress : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
            Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            LoadUserAddress();
        }
    }

    // ================= LOAD ADDRESS (Same as PlaceOrder.cs Pattern) =================

    void LoadUserAddress()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT Name, Mobile, Email, Address FROM Users WHERE UserID=@uid", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                // Existing address format (District, Taluka, City, Pincode)
                string address = dr["Address"].ToString();
                string[] parts = address.Split(',');

                if (parts.Length >= 4)
                {
                    txtDistrict.Text = parts[0].Replace("District: ", "").Trim();
                    txtTaluka.Text = parts[1].Replace("Taluka: ", "").Trim();
                    txtCity.Text = parts[2].Replace("City: ", "").Trim();
                    txtPincode.Text = parts[3].Replace("Pincode: ", "").Trim();
                }

                // Name, Mobile, Email
                txtName.Text = dr["Name"].ToString();
                txtMobile.Text = dr["Mobile"].ToString();
                txtEmail.Text = dr["Email"].ToString();
            }
        }
    }

    // ================= UPDATE ADDRESS =================

    protected void btnUpdateAddress_Click(object sender, EventArgs e)
    {
        string fullAddress =
            "District: " + txtDistrict.Text + ", " +
            "Taluka: " + txtTaluka.Text + ", " +
            "City: " + txtCity.Text + ", " +
            "Pincode: " + txtPincode.Text;

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                UPDATE Users 
                SET Name=@n, Mobile=@m, Email=@e, Address=@a 
                WHERE UserID=@uid", con);

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@m", txtMobile.Text);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@a", fullAddress);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblAddressMsg.Text = "✔ Address updated successfully!";
    }
}