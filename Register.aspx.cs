using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;

public partial class Register : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            btnResendOTP.Enabled = false;
        }

        if (Session["OTPExpiry"] != null)
        {
            DateTime expiry = (DateTime)Session["OTPExpiry"];
            if (DateTime.Now >= expiry)
            {
                btnResendOTP.Enabled = true;
                lblTimer.Text = "⏰ OTP expired. You can resend.";
            }
        }
    }


    protected void btnSendOTP_Click(object sender, EventArgs e)
    {
        Random rnd = new Random();
        string otp = rnd.Next(100000, 999999).ToString();

        Session["RegOTP"] = otp;
        Session["OTPExpiry"] = DateTime.Now.AddMinutes(2);
        Session["RegEmail"] = txtEmail.Text;

        // 📧 Send Email
        MailMessage mail = new MailMessage();
        mail.From = new MailAddress("prajapatideep618@gmail.com");
        mail.To.Add(txtEmail.Text);
        mail.Subject = "OTP Verification";
        mail.Body = "Your OTP is: " + otp + "\nValid for 2 minutes";

        SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
        smtp.Credentials = new NetworkCredential(
            "prajapatideep618@gmail.com",
            "oyhonlddnvgykfdo"
        );
        smtp.EnableSsl = true;
        smtp.Send(mail);

        // UI switch
        pnlStep1.Visible = false;
        pnlStep2.Visible = true;

        btnResendOTP.Enabled = false;
        lblMsg.Text = "✅ OTP sent. Valid for 2 minutes";

        hfExpiry.Value = Session["OTPExpiry"].ToString();

        ClientScript.RegisterStartupScript(
            this.GetType(),
            "StartTimer",
            "startTimer();",
            true
        );
    }

    protected void btnRegister_Click(object sender, EventArgs e)
    {
        // ❌ OTP not sent
        if (Session["RegOTP"] == null || Session["OTPExpiry"] == null)
        {
            lblMsg.Text = "❌ Please send OTP first.";
            return;
        }

        // ⏰ Expiry check
        DateTime expireTime = (DateTime)Session["OTPExpiry"];
        if (DateTime.Now > expireTime)
        {
            lblMsg.Text = "⏰ OTP expired. Please resend OTP.";
            btnResendOTP.Enabled = true;
            return;
        }

        // ❌ OTP mismatch
        if (txtOTP.Text.Trim() != Session["RegOTP"].ToString())
        {
            lblMsg.Text = "❌ Invalid OTP.";
            return;
        }

        // ❌ Password mismatch
        if (txtPassword.Text != txtConfirm.Text)
        {
            lblMsg.Text = "❌ Passwords do not match.";
            return;
        }

        // ✅ Insert User
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO Users (Name,Email,Password,Mobile,Address,UserType) " +
                "VALUES (@n,@e,@p,@m,@a,'Customer')", con);

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@p", txtPassword.Text);
            cmd.Parameters.AddWithValue("@m", txtMobile.Text);
            cmd.Parameters.AddWithValue("@a", txtAddress.Text);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        // 🧹 Clear Sessions
        Session.Remove("RegOTP");
        Session.Remove("OTPExpiry");
        Session.Remove("RegEmail");

        lblMsg.Text = "🎉 Registration Successful";
    }

    protected void btnResendOTP_Click(object sender, EventArgs e)
    {
        Random rnd = new Random();
        string otp = rnd.Next(100000, 999999).ToString();

        Session["RegOTP"] = otp;
        Session["OTPExpiry"] = DateTime.Now.AddMinutes(2);

        hfExpiry.Value = Session["OTPExpiry"].ToString();

        MailMessage mail = new MailMessage();
        mail.From = new MailAddress("prajapatideep618@gmail.com");
        mail.To.Add(txtEmail.Text);
        mail.Subject = "Resent OTP";
        mail.Body = "Your new OTP is: " + otp;

        SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
        smtp.Credentials = new NetworkCredential(
            "prajapatideep618@gmail.com",
            "oyhonlddnvgykfdo");
        smtp.EnableSsl = true;
        smtp.Send(mail);

        btnResendOTP.Enabled = false;

        ClientScript.RegisterStartupScript(
            this.GetType(),
            "RestartTimer",
            "startTimer();",
            true
        );

        lblMsg.Text = "🔁 OTP resent successfully";
    }
}