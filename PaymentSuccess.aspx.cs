using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System.IO;

public partial class PaymentSuccess : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
        {
            Response.Redirect("Login.aspx");
        }
        if (!IsPostBack)
        {
            lblAmount.Text = Request.QueryString["amt"];
            lblTxnID.Text = "TXN" + DateTime.Now.Ticks.ToString().Substring(10);
            lblDate.Text = DateTime.Now.ToString();
        }
    }

  protected void btnConfirmOrder_Click(object sender, EventArgs e)
{
    int userId = Convert.ToInt32(Session["UserID"]);
    decimal amount = Convert.ToDecimal(lblAmount.Text);

    using (SqlConnection con = new SqlConnection(cs))
    {
        con.Open();
        SqlTransaction tr = con.BeginTransaction();

        try
        {
            // 1️⃣ Insert Order
            SqlCommand cmdOrder = new SqlCommand(@"
            INSERT INTO Orders
            (UserID, OrderDate, OrderPriority, OrderStatus, TotalAmount, PaymentMethod, PaymentStatus)
            OUTPUT INSERTED.OrderID
            VALUES (@uid, GETDATE(), 'Normal', 'Confirmed', @amt, 'UPI', 'Paid')",
            con, tr);

            cmdOrder.Parameters.AddWithValue("@uid", userId);
            cmdOrder.Parameters.AddWithValue("@amt", amount);

            int orderId = Convert.ToInt32(cmdOrder.ExecuteScalar());

                // ================= SINGLE MEDICINE ORDER =================
                if (Session["Mode"].ToString() == "single")
                {
                    int qty = Convert.ToInt32(Session["Qty"]);
                    decimal price = Convert.ToDecimal(Session["Price"]);
                    int mid = Convert.ToInt32(Session["MedicineID"]);

                    SqlCommand cmdDet = new SqlCommand(@"
    INSERT INTO OrderDetails
    (OrderID, MedicineID, Quantity, Price, TotalPrice)
    VALUES(@oid,@mid,@qty,@price,@total)", con, tr);

                    cmdDet.Parameters.AddWithValue("@oid", orderId);
                    cmdDet.Parameters.AddWithValue("@mid", mid);
                    cmdDet.Parameters.AddWithValue("@qty", qty);
                    cmdDet.Parameters.AddWithValue("@price", price);
                    cmdDet.Parameters.AddWithValue("@total", qty * price);

                    cmdDet.ExecuteNonQuery();

                    // Reduce stock
                    SqlCommand cmdReduce = new SqlCommand(
                    "UPDATE Medicines SET StockQty = StockQty - @qty WHERE MedicineID=@mid",
                    con, tr);

                    cmdReduce.Parameters.AddWithValue("@qty", qty);
                    cmdReduce.Parameters.AddWithValue("@mid", mid);

                    cmdReduce.ExecuteNonQuery();
                }

                // ================= CART ORDER =================
                else
            {
                SqlCommand cmdDet = new SqlCommand(@"
                INSERT INTO OrderDetails
                (OrderID, MedicineID, Quantity, Price, TotalPrice)
                SELECT @oid, MedicineID, Quantity, Price, (Quantity*Price)
                FROM Cart WHERE UserID=@uid",
                con, tr);

                cmdDet.Parameters.AddWithValue("@oid", orderId);
                cmdDet.Parameters.AddWithValue("@uid", userId);
                cmdDet.ExecuteNonQuery();

                // Reduce stock
                SqlCommand cmdReduceAll = new SqlCommand(@"
                UPDATE Medicines 
                SET StockQty = StockQty - C.Quantity
                FROM Cart C
                WHERE Medicines.MedicineID = C.MedicineID 
                AND C.UserID = @uid",
                con, tr);

                cmdReduceAll.Parameters.AddWithValue("@uid", userId);
                cmdReduceAll.ExecuteNonQuery();

                // Clear cart
                SqlCommand cmdClear = new SqlCommand(
                "DELETE FROM Cart WHERE UserID=@uid", con, tr);

                cmdClear.Parameters.AddWithValue("@uid", userId);
                cmdClear.ExecuteNonQuery();
            }

            // ================= INSERT PAYMENT =================
            SqlCommand cmdPay = new SqlCommand(@"
            INSERT INTO Payments
            (OrderID, UserID, Amount, PaymentMethod, UPITransactionID, Status, PaymentDate)
            VALUES (@oid,@uid,@amt,'UPI',@txn,'Paid',GETDATE())",
            con, tr);

            cmdPay.Parameters.AddWithValue("@oid", orderId);
            cmdPay.Parameters.AddWithValue("@uid", userId);
            cmdPay.Parameters.AddWithValue("@amt", amount);
            cmdPay.Parameters.AddWithValue("@txn", lblTxnID.Text);

            cmdPay.ExecuteNonQuery();

            tr.Commit();

            lblMsg.Text = "✅ Payment Successful! Order Confirmed. Order ID : " + orderId;
        }
        catch
        {
            tr.Rollback();
            lblMsg.Text = "❌ Order failed. Please try again.";
        }
    }
}

    protected void btnDownload_Click(object sender, EventArgs e)
    {
        string fileName = "PaymentReceipt_" + lblTxnID.Text + ".pdf";

        Document doc = new Document();
        MemoryStream ms = new MemoryStream();

        PdfWriter.GetInstance(doc, ms);

        doc.Open();

        doc.Add(new Paragraph("ALPHA MEDICAL STORE"));
        doc.Add(new Paragraph("PAYMENT RECEIPT"));
        doc.Add(new Paragraph("--------------------------------------------------"));

        doc.Add(new Paragraph("Transaction ID : " + lblTxnID.Text));
        doc.Add(new Paragraph("Amount Paid : ₹" + lblAmount.Text));
        doc.Add(new Paragraph("Payment Method : " + lblMethod.Text));
        doc.Add(new Paragraph("Payment Date : " + lblDate.Text));
        doc.Add(new Paragraph("Status : SUCCESS"));

        doc.Add(new Paragraph("--------------------------------------------------"));
        doc.Add(new Paragraph("Thank you for your purchase!"));

        doc.Close();

        Response.ContentType = "application/pdf";
        Response.AddHeader("content-disposition", "attachment;filename=" + fileName);
        Response.BinaryWrite(ms.ToArray());
        Response.End();
    }
}