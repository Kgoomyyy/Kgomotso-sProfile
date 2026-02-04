using System;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize session language if not set
            if (Session["ui_language"] == null)
            {
                Session["ui_language"] = "en";
            }

            // Set selected language on page load
            if (!IsPostBack)
            {
                ddlLanguage.SelectedValue = Session["ui_language"]?.ToString() ?? "en";
            }
        }

        protected void ddlLanguage_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Store selected language in session
            Session["ui_language"] = ddlLanguage.SelectedValue;

            // Reload the current page to apply translation
            Response.Redirect(Request.RawUrl);
        }
    }
}