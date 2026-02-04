using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm13 : System.Web.UI.Page
    {
        public object Webapplication1 { get; private set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadTrimesterTips();
            }
        }

        private void LoadTrimesterTips()
        {
            try
            {
                string trimester = Request.QueryString["trimester"] ?? "FirstTrimester";
                ContentService contentService = new ContentService();

                var allItems = contentService.GetAllContent();

                var trimesterTips = allItems
                    .Where(t => t.ContentType == "HealthTip"
                             && t.Category == trimester
                             && t.IsPublished)
                    .OrderByDescending(t => t.PublishedDate)
                    .ToList();

                if (trimesterTips.Any())
                {
                    rptTrimesterTips.DataSource = trimesterTips.Select(t => new
                    {
                        TipTitle = t.Title,
                        TipContent = t.ContentText,
                        TipIcon = "💡",
                        TipImage = string.IsNullOrEmpty(t.ImageURL)
                            ? "~/images/no-image.png" // fallback image
                            : t.ImageURL
                    });
                    rptTrimesterTips.DataBind();
                }
                else
                {
                    lblMessage.Text = $"No health tips available for {trimester}.";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error loading tips: " + ex.Message;
            }
        }

    }
}