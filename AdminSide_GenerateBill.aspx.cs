using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using iTextSharp.text;
using iTextSharp.text.pdf;
using System.IO;

public partial class AdminSide_GenerateBill : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString);

    protected void btnDownload_Click(object sender, EventArgs e)
    {
        int orderID = Convert.ToInt32(Request.QueryString["oid"]);

        GenerateInvoice(orderID);
    }

    void GenerateInvoice(int orderID)
    {
        Document doc = new Document();
        MemoryStream ms = new MemoryStream();
        PdfWriter.GetInstance(doc, ms);

        doc.Open();

        // Title
        doc.Add(new Paragraph("Alpha MEDICAL STORE"));
        doc.Add(new Paragraph("Kheralu, Gujarat"));
        doc.Add(new Paragraph(" "));

        // Order + Customer Info
        SqlCommand cmd = new SqlCommand(@"
        SELECT o.OrderID, o.OrderDate, o.TotalAmount, o.PaymentMethod, o.OrderStatus,
               u.Name, u.Mobile, u.Address
        FROM Orders o
        INNER JOIN Users u ON o.UserID = u.UserID
        WHERE o.OrderID=@id", con);

        cmd.Parameters.AddWithValue("@id", orderID);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            doc.Add(new Paragraph("Order ID: " + dr["OrderID"].ToString()));
            doc.Add(new Paragraph("Date: " + dr["OrderDate"].ToString()));
            doc.Add(new Paragraph("Payment: " + dr["PaymentMethod"].ToString()));
            doc.Add(new Paragraph("Status: " + dr["OrderStatus"].ToString()));
            doc.Add(new Paragraph(" "));

            doc.Add(new Paragraph("Customer Details"));
            doc.Add(new Paragraph("Name: " + dr["Name"].ToString()));
            doc.Add(new Paragraph("Mobile: " + dr["Mobile"].ToString()));
            doc.Add(new Paragraph("Address: " + dr["Address"].ToString()));
        }

        con.Close();

        doc.Add(new Paragraph(" "));

        // Table
        PdfPTable table = new PdfPTable(4);
        table.AddCell("Medicine");
        table.AddCell("Qty");
        table.AddCell("Price");
        table.AddCell("Total");

        SqlDataAdapter da = new SqlDataAdapter(@"
        SELECT m.MedicineName, od.Quantity, od.Price, od.TotalPrice
        FROM OrderDetails od
        INNER JOIN Medicines m ON od.MedicineID = m.MedicineID
        WHERE od.OrderID=@id", con);

        da.SelectCommand.Parameters.AddWithValue("@id", orderID);

        DataTable dt = new DataTable();
        da.Fill(dt);

        foreach (DataRow row in dt.Rows)
        {
            table.AddCell(row["MedicineName"].ToString());
            table.AddCell(row["Quantity"].ToString());
            table.AddCell(row["Price"].ToString());
            table.AddCell(row["TotalPrice"].ToString());
        }

        doc.Add(table);

        // Total
        doc.Add(new Paragraph(" "));
        SqlCommand totalCmd = new SqlCommand("SELECT TotalAmount FROM Orders WHERE OrderID=@id", con);
        totalCmd.Parameters.AddWithValue("@id", orderID);

        con.Open();
        object total = totalCmd.ExecuteScalar();
        con.Close();

        doc.Add(new Paragraph("Grand Total: " + total.ToString()));
        doc.Add(new Paragraph(" "));
        doc.Add(new Paragraph("Thank you for your purchase!"));

        doc.Close();

        Response.ContentType = "application/pdf";
        Response.AddHeader("content-disposition", "attachment;filename=Invoice_" + orderID + ".pdf");
        Response.OutputStream.Write(ms.ToArray(), 0, ms.ToArray().Length);
        Response.End();
    }
}