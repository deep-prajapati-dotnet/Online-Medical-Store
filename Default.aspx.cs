using System;

public partial class _Default : System.Web.UI.Page
{
    protected void RedirectLogin(object sender, EventArgs e)
    {
        Response.Redirect("Login.aspx");
    }
}