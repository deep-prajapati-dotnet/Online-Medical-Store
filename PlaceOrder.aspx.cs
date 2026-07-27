using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections.Generic;

public partial class PlaceOrder : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["MedicalDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserID"] == null)
            Response.Redirect("Login.aspx");

        if (!IsPostBack)
        {
            LoadUserAddress();
            ViewState["PrescriptionUploaded"] = false;

            if (Request.QueryString["mid"] != null)
            {
                ViewState["Mode"] = "single";
                ViewState["MedicineID"] = Request.QueryString["mid"];

                txtTotalQty.Visible = false;
                txtTotalQty.Style["display"] = "none";
                lblcartqty.Visible = false;
                lblcartqty.Style["display"] = "none";

                LoadSingleMedicine();
            }
            else if (Request.QueryString["from"] == "cart")
            {
                ViewState["Mode"] = "cart";

                // 🟦 Show Cart Panel
                pnlCartProduct.Visible = true;
                


                // Load cart data
                LoadCartBoxes();   // show images & details in boxes
                LoadCartTotal();   // total amount
                LoadCartTotalQuantity();//total qty
                CheckPrescriptionFromCart();

                // hide quantity controls
                txtQty.Visible = false;
                lblQtyTitle.Visible = false;
                btnInc.Visible = false;   
                btnDec.Visible = false;
                imgMedicine.Visible = false;
                lblPrice.Visible = false;
                lblPriceText.Visible = false;
                lblPriceText.Style["display"] = "none";
                lblPrice.Style["display"] = "none";
                imgMedicine.Style["display"] = "none";
                btnDec.Style["display"] = "none";
                btnInc.Style["display"] = "none";
                txtQty.Style["display"] = "none";
                lblQtyTitle.Style["display"] = "none";
                
            }
            else
            {
                Response.Redirect("UserHome.aspx");
            }
        }
    }

    // ================= PRODUCT =================

    void LoadSingleMedicine()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "SELECT ImagePath,MedicineName, Price, IsPrescriptionRequired FROM Medicines WHERE MedicineID=@mid", con);
            cmd.Parameters.AddWithValue("@mid", ViewState["MedicineID"]);
            con.Open();

            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                lblMedicine.Text = dr["MedicineName"].ToString();
                lblPrice.Text = dr["Price"].ToString();
                lblItemTotal.Text = dr["Price"].ToString();

                if (dr["ImagePath"] != DBNull.Value)
                    imgMedicine.ImageUrl = dr["ImagePath"].ToString();

                ViewState["PrescriptionRequired"] =
                    dr["IsPrescriptionRequired"].ToString().ToLower() == "yes";
            }
        }
    }

    protected void txtQty_TextChanged(object sender, EventArgs e)
    {
        int qty = Convert.ToInt32(txtQty.Text);
        decimal price = Convert.ToDecimal(lblPrice.Text);
        lblItemTotal.Text = (qty * price).ToString("0.00");
    }

    void LoadCartTotal()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT ISNULL(SUM(c.Quantity * m.Price),0)
                FROM Cart c
                INNER JOIN Medicines m ON c.MedicineID = m.MedicineID
                WHERE c.UserID = @uid", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            con.Open();

            decimal total = Convert.ToDecimal(cmd.ExecuteScalar());
            lblMedicine.Text = "Cart Items";
            lblPrice.Text = total.ToString("0.00");
            lblItemTotal.Text = total.ToString("0.00");
        }
    }

    void CheckPrescriptionFromCart()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT COUNT(*)
                FROM Cart c
                INNER JOIN Medicines m ON c.MedicineID=m.MedicineID
                WHERE c.UserID=@uid AND m.IsPrescriptionRequired='Yes'", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            con.Open();

            ViewState["PrescriptionRequired"] = Convert.ToInt32(cmd.ExecuteScalar()) > 0;
        }
    }

    // ================= ADDRESS =================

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
                lblAddressView.Text =
                    "<b>" + dr["Name"] + "</b><br/>" +
                    dr["Mobile"] + "<br/>" +
                    dr["Email"] + "<br/><br/>" +
                    dr["Address"].ToString().Replace(",", "<br/>");

                txtName.Text = dr["Name"].ToString();
                txtMobile.Text = dr["Mobile"].ToString();
                txtEmail.Text = dr["Email"].ToString();
            }
        }
    }

    protected void btnToAddress_Click(object sender, EventArgs e)
    {
        pnlProduct.Visible = false;
        pnlAddress.Visible = true;
        pnlCartProduct.Visible = false;
    }

    protected void btnEditAddress_Click(object sender, EventArgs e)
    {
        pnlAddressView.Visible = false;
        pnlAddressEdit.Visible = true;
        pnlCartProduct.Visible = false;
    }

    protected void btnUpdateAddress_Click(object sender, EventArgs e)
    {
        string fullAddress =
            "District: " + txtDistrict.Text + ", " +
            "Taluka: " + txtTaluka.Text + ", " +
            "City: " + txtCity.Text + ", " +
            "Pincode: " + txtPincode.Text;

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "UPDATE Users SET Name=@n, Mobile=@m, Email=@e, Address=@a WHERE UserID=@uid", con);

            cmd.Parameters.AddWithValue("@n", txtName.Text);
            cmd.Parameters.AddWithValue("@m", txtMobile.Text);
            cmd.Parameters.AddWithValue("@e", txtEmail.Text);
            cmd.Parameters.AddWithValue("@a", fullAddress);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblAddressMsg.Text = "✔ Address updated successfully";
        LoadUserAddress();
        pnlAddressEdit.Visible = false;
        pnlAddressView.Visible = true;
    }

    protected void btnAddressContinue_Click(object sender, EventArgs e)
    {
        pnlAddress.Visible = false;

        if ((bool)ViewState["PrescriptionRequired"])
            pnlPrescription.Visible = true;
        else
            ShowSummary();
    }

    // ================= PRESCRIPTION =================

    protected void btnUpload_Click(object sender, EventArgs e)
    {
        if (!fuPrescription.HasFile)
        {
            lblUploadMsg.Text = "❌ Prescription required";
            return;
        }

        string file = DateTime.Now.Ticks + "_" + fuPrescription.FileName;
        fuPrescription.SaveAs(Server.MapPath("~/Prescriptions/" + file));

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
                INSERT INTO Prescription
                (UserID, PrescriptionType, FilePath, UploadDate, ExpiryDate, Status)
                VALUES(@uid,@t,@p,GETDATE(),DATEADD(day,7,GETDATE()),'Pending')", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            cmd.Parameters.AddWithValue("@t", ddlType.SelectedValue);
            cmd.Parameters.AddWithValue("@p",  file);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        ViewState["PrescriptionUploaded"] = true;
        lblUploadMsg.Text = "✔ Prescription uploaded";
    }

    protected void btnToSummary_Click(object sender, EventArgs e)
    {
        if ((bool)ViewState["PrescriptionRequired"] &&
            !(bool)ViewState["PrescriptionUploaded"])
        {
            lblUploadMsg.Text = "❌ Upload prescription to continue";
            return;
        }

        ShowSummary();
    }

    // ================= SUMMARY =================

    void ShowSummary()
    {
        pnlPrescription.Visible = false;
        pnlSummary.Visible = true;
        pnlOrderType.Visible = true;
        pnlPayment.Visible = true;
        btnConfirm.Visible = true;
        Button1.Visible = true;

        lblItemsTotal.Text = lblItemTotal.Text;
        rblOrderType_SelectedIndexChanged(null, null);

        rblOrderType.SelectedValue = "Normal";
        rblPayment.SelectedIndex = 0;
    }
    // ================= FINAL ORDER OR PAYMENT =================

    protected void btnConfirm_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserID"]);
        string orderPriority = rblOrderType.SelectedValue;
        decimal totalAmount = Convert.ToDecimal(lblGrandTotal.Text);

       
        if (rblPayment.SelectedItem.Text == "Online Payment")
        {
            // Check single order
            if (ViewState["Mode"].ToString() == "single")
            {
                Session["Mode"] = "single";
                Session["Qty"] = txtQty.Text;
                Session["Price"] = lblPrice.Text;
                Session["MedicineID"] = ViewState["MedicineID"];
            }
            else
            {
                Session["Mode"] = "cart";
            }

            // amount pass
            Response.Redirect("OnlinePayment.aspx?amt=" + totalAmount);
            return;
        }

        // ================= CASH ON DELIVERY =================
        int orderId;

        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();
            SqlTransaction tr = con.BeginTransaction();

            try
            {
                // INSERT ORDER
                SqlCommand cmdOrder = new SqlCommand(@"
            INSERT INTO Orders
            (UserID, OrderDate, OrderPriority, OrderStatus, TotalAmount)
            OUTPUT INSERTED.OrderID
            VALUES(@uid, GETDATE(), @priority, 'Pending', @total)",
                    con, tr);

                cmdOrder.Parameters.AddWithValue("@uid", userId);
                cmdOrder.Parameters.AddWithValue("@priority", orderPriority);
                cmdOrder.Parameters.AddWithValue("@total", totalAmount);

                orderId = Convert.ToInt32(cmdOrder.ExecuteScalar());

                // INSERT ORDER DETAILS
                if (ViewState["Mode"].ToString() == "single")
                {
                    int qty = Convert.ToInt32(txtQty.Text);
                    decimal price = Convert.ToDecimal(lblPrice.Text);

                    SqlCommand cmdDet = new SqlCommand(@"
                INSERT INTO OrderDetails
                (OrderID, MedicineID, Quantity, Price, TotalPrice)
                VALUES(@oid,@mid,@qty,@price,@total)",
                        con, tr);

                    cmdDet.Parameters.AddWithValue("@oid", orderId);
                    cmdDet.Parameters.AddWithValue("@mid", ViewState["MedicineID"]);
                    cmdDet.Parameters.AddWithValue("@qty", qty);
                    cmdDet.Parameters.AddWithValue("@price", price);
                    cmdDet.Parameters.AddWithValue("@total", qty * price);

                    cmdDet.ExecuteNonQuery();
                    //  MISUSE LOGIC 
                    SqlCommand misuseCmd = new SqlCommand(@"
                    INSERT INTO MedicineMisuseLog (UserID, MedicineID, AttemptDate, Reason)
                     SELECT @uid, @mid, GETDATE(), 'Repeated orders in short time'
                    WHERE (
                    SELECT COUNT(*) 
                    FROM Orders o
                    INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
                    WHERE o.UserID = @uid 
                    AND od.MedicineID = @mid
                    AND o.OrderDate >= DATEADD(DAY, -7, GETDATE())) > 3", con, tr);

                    misuseCmd.Parameters.AddWithValue("@uid", userId);
                    misuseCmd.Parameters.AddWithValue("@mid", ViewState["MedicineID"]);

                    misuseCmd.ExecuteNonQuery();
                    // Reduce stock (single)
                    SqlCommand cmdReduce = new SqlCommand(
                        "UPDATE Medicines SET StockQty = StockQty - @qty WHERE MedicineID = @mid",
                        con, tr);

                    cmdReduce.Parameters.AddWithValue("@qty", qty);
                    cmdReduce.Parameters.AddWithValue("@mid", ViewState["MedicineID"]);
                    cmdReduce.ExecuteNonQuery();
                }
                else
                {
                    // Insert all cart items into order details
                    SqlCommand cmdDet = new SqlCommand(@"
                INSERT INTO OrderDetails
                (OrderID, MedicineID, Quantity, Price, TotalPrice)
                SELECT @oid, MedicineID, Quantity, Price, (Quantity*Price)
                FROM Cart WHERE UserID=@uid",
                        con, tr);

                    cmdDet.Parameters.AddWithValue("@oid", orderId);
                    cmdDet.Parameters.AddWithValue("@uid", userId);
                    cmdDet.ExecuteNonQuery();

                    //  MISUSE LOGIC START

                    List<int> medList = new List<int>();

                    SqlCommand cmdCartItems = new SqlCommand(
                        "SELECT MedicineID FROM Cart WHERE UserID=@uid", con, tr);

                    cmdCartItems.Parameters.AddWithValue("@uid", userId);

                    using (SqlDataReader dr = cmdCartItems.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            medList.Add(Convert.ToInt32(dr["MedicineID"]));
                        }
                    }
                    foreach (int mid in medList)
                    {
                        SqlCommand misuseCmd = new SqlCommand(@"
                        INSERT INTO MedicineMisuseLog (UserID, MedicineID, AttemptDate, Reason)
                        SELECT @uid, @mid, GETDATE(), 'Repeated orders in short time'
                        WHERE (
                        SELECT COUNT(*) 
                        FROM Orders o
                        INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
                        WHERE o.UserID = @uid 
                        AND od.MedicineID = @mid
                        AND o.OrderDate >= DATEADD(DAY, -7, GETDATE())) > 3", con, tr);

                        misuseCmd.Parameters.AddWithValue("@uid", userId);
                        misuseCmd.Parameters.AddWithValue("@mid", mid);

                        misuseCmd.ExecuteNonQuery();
                    }
                    // MISUSE LOGIC END

                    // Reduce stock for all cart medicines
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

                tr.Commit();
                lblMsg.Text = "✅ Order placed successfully (" + orderPriority + ")";
            }
            catch
            {
                tr.Rollback();
                lblMsg.Text = "❌ Order failed. Please try again.";
            }
        }
    }

    void LoadCartBoxes()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(@"
            SELECT m.MedicineName, m.ImagePath, c.Quantity, m.Price
            FROM Cart c
            INNER JOIN Medicines m ON c.MedicineID = m.MedicineID
            WHERE c.UserID = @uid", con);

            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);
            con.Open();

            rptCartBoxes.DataSource = cmd.ExecuteReader();
            rptCartBoxes.DataBind();
        }
    }
    private void LoadCartTotalQuantity()
    {
        DataTable dt = GetCartFromSessionOrDB();  

        int totalQty = 0;

        foreach (DataRow row in dt.Rows)
        {
            totalQty += Convert.ToInt32(row["Quantity"]);
        }

        txtTotalQty.Text = totalQty.ToString();
    }
    private DataTable GetCartFromSessionOrDB()
    {
        DataTable dt = new DataTable();

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand("SELECT MedicineID, Quantity FROM Cart WHERE UserID=@uid", con);
            cmd.Parameters.AddWithValue("@uid", Session["UserID"]);

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            da.Fill(dt);
        }

        return dt;
    }
    protected void rblOrderType_SelectedIndexChanged(object sender, EventArgs e)
    {
        decimal itemTotal = Convert.ToDecimal(lblItemsTotal.Text);
        decimal delivery = 30;
        decimal emergencyCharge = 0;

        if (rblOrderType.SelectedValue == "Emergency")
        {
            emergencyCharge = 50;
            pnlEmergencyCharge.Visible = true;
            lblEmergencyCharge.Text = emergencyCharge.ToString();
            lblOrderTypeInfo.ForeColor = System.Drawing.Color.Red;
            lblOrderTypeInfo.Text = "Emergency order extra charge applied: ₹50";
        }
        else
        {
            pnlEmergencyCharge.Visible = false;
            lblOrderTypeInfo.ForeColor = System.Drawing.Color.Green;
            lblOrderTypeInfo.Text = "Emergency order will be processed faster.";
        }

        decimal grandTotal = itemTotal + delivery + emergencyCharge;
        lblGrandTotal.Text = grandTotal.ToString("0.00");
    }
    // BACK → PRODUCT
    protected void btnBackToProduct_Click(object sender, EventArgs e)
    {
        if (ViewState["Mode"].ToString() == "single")
            pnlCartProduct.Visible = false;
        else
        pnlCartProduct.Visible = true;
        pnlProduct.Visible = true;
        pnlAddress.Visible = false;
        pnlPrescription.Visible = false;
        pnlOrderType.Visible = false;
        pnlSummary.Visible = false;
        pnlPayment.Visible = false;
    }

    // BACK → ADDRESS
    protected void btnBackToAddress_Click(object sender, EventArgs e)
    {
        pnlProduct.Visible = false;
        pnlAddress.Visible = true;
        pnlPrescription.Visible = false;
        pnlOrderType.Visible = false;
        pnlSummary.Visible = false;
        pnlPayment.Visible = false;
    }

    // BACK → PRESCRIPTION
    protected void btnBackToPrescription_Click(object sender, EventArgs e)
    {
        pnlProduct.Visible = false;
        pnlAddress.Visible = false;
        pnlPrescription.Visible = true;
        pnlOrderType.Visible = false;
        pnlSummary.Visible = false;
        pnlPayment.Visible = false;
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if ((bool)ViewState["PrescriptionRequired"])
        {
            // Normal flow → Prescription panel
            pnlProduct.Visible = false;
            pnlAddress.Visible = false;
            pnlPrescription.Visible = true;
            pnlOrderType.Visible = false;
            pnlSummary.Visible = false;
            pnlPayment.Visible = false;
            btnConfirm.Visible = false;
            Button1.Visible = false;

        }
        else
        {
            // Skip prescription → Direct Address
            pnlProduct.Visible = false;
            pnlAddress.Visible = true;
            pnlPrescription.Visible = false;
            pnlOrderType.Visible = false;
            pnlSummary.Visible = false;
            pnlPayment.Visible = false;
            btnConfirm.Visible = false;
            Button1.Visible = false;
        }
    }

    protected void btnbacktocart_Click(object sender, EventArgs e)
    {
        if (ViewState["Mode"].ToString() == "single")
            Response.Redirect("UserHome.aspx");
        else
            Response.Redirect("Cart.aspx");
    }

}
