using System;
using System.Drawing;
using System.IO;
using QRCoder; // Install QRCoder from NuGet

public partial class OnlinePayment : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["amt"] == null)
            {
                Response.Redirect("UserHome.aspx");
                return;
            }

            string amount = Request.QueryString["amt"];
            lblAmount.Text = amount;

            // =============== CHANGE YOUR UPI ID HERE ======================
            string upiID = "pdeep2032@okaxis";
            string payeeName = "Deep Prajapati";      
            // =============================================================

            string upiLink =
                       "upi://pay?pa=" + upiID + "&pn=" + payeeName + "&am=" + amount + "&cu=INR";


            lblUpiInfo.Text = "Scan QR to Pay Using GPay / PhonePe / Paytm";

            GenerateQR(upiLink);
        }
    }

    void GenerateQR(string upi)
    {
        QRCodeGenerator qrGen = new QRCodeGenerator();
        QRCodeData qrData = qrGen.CreateQrCode(upi, QRCodeGenerator.ECCLevel.Q);

        QRCode qr = new QRCode(qrData);
        Bitmap qrImg = qr.GetGraphic(20);

        using (MemoryStream ms = new MemoryStream())
        {
            qrImg.Save(ms, System.Drawing.Imaging.ImageFormat.Png);
            string base64 = Convert.ToBase64String(ms.ToArray());
            imgQR.ImageUrl = "data:image/png;base64," + base64;
        }
    }

    protected void btnContinue_Click(object sender, EventArgs e)
    {
        
        Response.Redirect("VerifyPayment.aspx?amt=" + lblAmount.Text);

        //Response.Redirect("PaymentSuccess.aspx?amt=" + lblAmount.Text + "&uid=" + Session["UserID"]);
    }
}
