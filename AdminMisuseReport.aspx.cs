using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class AdminMisuseReport : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            LoadMisuse();
    }

    void LoadMisuse()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                @"SELECT m.LogID,
                         u.Name AS UserName,
                         med.MedicineName,
                         m.AttemptDate,
                         m.Reason
                  FROM MedicineMisuseLog m
                  JOIN Users u ON m.UserID = u.UserID
                  JOIN Medicines med ON m.MedicineID = med.MedicineID
                  ORDER BY m.AttemptDate DESC", con);

            DataTable dt = new DataTable();
            da.Fill(dt);

            gvMisuse.DataSource = dt;
            gvMisuse.DataBind();
        }
    }
}