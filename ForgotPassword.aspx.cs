using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Net;
using System.Net.Mail;

public partial class ForgotPassword : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            btnResendOTP.Enabled = false;
        }
    }

    protected void btnSendOTP_Click(object sender, EventArgs e)
    {
        // 🔹 Check Email Exists
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT COUNT(*) FROM Users WHERE Email=@e", con);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);

            con.Open();
            int count = Convert.ToInt32(cmd.ExecuteScalar());

            if (count == 0)
            {
                lblMsg.Text = "❌ Email not registered";
                return;
            }
        }

        // 🔹 Generate OTP
        string otp = new Random().Next(100000, 999999).ToString();

        Session["FP_OTP"] = otp;
        Session["FP_Email"] = txtEmail.Text;
        Session["FP_Expiry"] = DateTime.Now.AddMinutes(2);

        hfExpiry.Value = Session["FP_Expiry"].ToString();

        // 🔹 Send Mail
        MailMessage mail = new MailMessage();
        mail.From = new MailAddress("prajapatideep618@gmail.com");
        mail.To.Add(txtEmail.Text);
        mail.Subject = "Password Reset OTP";
        mail.Body = "Your OTP is: " + otp;

        SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
        smtp.Credentials = new NetworkCredential(
            "prajapatideep618@gmail.com",
            "oyhonlddnvgykfdo");
        smtp.EnableSsl = true;
        smtp.Send(mail);

        // 🔹 Switch Panel
        pnlEmail.Visible = false;
        pnlReset.Visible = true;

        btnResendOTP.Enabled = false;
        ClientScript.RegisterStartupScript(this.GetType(),
            "timer", "startTimer();", true);

        lblMsg.Text = "✅ OTP sent to email";
    }

    protected void btnResendOTP_Click(object sender, EventArgs e)
    {
        string otp = new Random().Next(100000, 999999).ToString();

        Session["FP_OTP"] = otp;
        Session["FP_Expiry"] = DateTime.Now.AddMinutes(2);
        hfExpiry.Value = Session["FP_Expiry"].ToString();

        MailMessage mail = new MailMessage();
        mail.From = new MailAddress("prajapatideep618@gmail.com");
        mail.To.Add(Session["FP_Email"].ToString());
        mail.Subject = "Resent OTP";
        mail.Body = "Your new OTP is: " + otp;

        SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
        smtp.Credentials = new NetworkCredential(
            "prajapatideep618@gmail.com",
            "oyhonlddnvgykfdo");
        smtp.EnableSsl = true;
        smtp.Send(mail);

        btnResendOTP.Enabled = false;
        ClientScript.RegisterStartupScript(this.GetType(),
            "timer", "startTimer();", true);

        lblMsg.Text = "🔁 OTP resent successfully";
    }

    protected void btnReset_Click(object sender, EventArgs e)
    {
        if (Session["FP_OTP"] == null || Session["FP_Expiry"] == null)
        {
            lblMsg.Text = "❌ OTP expired";
            return;
        }

        if (DateTime.Now > (DateTime)Session["FP_Expiry"])
        {
            lblMsg.Text = "⏰ OTP expired. Resend OTP.";
            return;
        }

        if (txtOTP.Text != Session["FP_OTP"].ToString())
        {
            lblMsg.Text = "❌ Invalid OTP";
            return;
        }

        if (txtNewPass.Text != txtConfirmPass.Text)
        {
            lblMsg.Text = "❌ Passwords do not match";
            return;
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "UPDATE Users SET Password=@p WHERE Email=@e", con);

            cmd.Parameters.AddWithValue("@p", txtNewPass.Text);
            cmd.Parameters.AddWithValue("@e", Session["FP_Email"].ToString());

            con.Open();
            cmd.ExecuteNonQuery();
        }

        Session.Clear();
        lblMsg.Text = "🎉 Password reset successful";
    }
}