using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm11 : System.Web.UI.Page
    {
        AdoptionServiceService service = new AdoptionServiceService();
       

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCenters();
            }
        }

        private void LoadCenters()
        {
            try
            {
                pnlLoading.Visible = true;
                pnlNoResults.Visible = false;

                // Get the search parameters
                string city = ddlRegion.SelectedValue?.Trim();
                string search = txtSearch.Text?.Trim();

                // Debug output to see what parameters are being passed
                System.Diagnostics.Debug.WriteLine($"LoadCenters - City: '{city}', Search: '{search}'");

                // Call the service method
                var centers = service.GetCenters(city, search);

                System.Diagnostics.Debug.WriteLine($"LoadCenters - Found {centers?.Count ?? 0} centers");

                BindCenters(centers);
                UpdateCentersJson(centers);
                UpdateCenterCount(centers?.Count ?? 0);

                if (centers == null || centers.Count == 0)
                {
                    pnlNoResults.Visible = true;
                    System.Diagnostics.Debug.WriteLine("No centers found - showing no results panel");
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in LoadCenters: " + ex.ToString());
                string errorMessage = "Failed to load centers. Please try again later.";
                ScriptManager.RegisterStartupScript(this, GetType(), "alert", $"alert('{errorMessage}');", true);
                pnlNoResults.Visible = true;
            }
            finally
            {
                pnlLoading.Visible = false;
            }
        }

        private void BindCenters(List<AdoptionService> centers)
        {
            
            rptCenters.DataSource = centers;
            rptCenters.DataBind();
        }

        private void UpdateCentersJson(List<AdoptionService> centers)
        {
            var serializer = new JavaScriptSerializer();
            List<object> markerData;

            if (centers != null && centers.Any())
            {
                markerData = centers.Select(c => new
                {
                    c.CenterID,
                    c.CenterName,
                    c.Address,
                    c.City,
                    c.Latitude,
                    c.Longitude
                }).ToList<object>();
            }
            else
            {
                markerData = new List<object>();
            }

            hdnCentersJson.Value = serializer.Serialize(markerData);
        }

        private void UpdateCenterCount(int count)
        {
            string text = count == 1 ? "1 Center" : $"{count} Centers";
            lblCenterCount.Text = text; // ASP.NET label

            // Also update the pill in UI via JavaScript
            ScriptManager.RegisterStartupScript(
                this,
                GetType(),
                "updateCenterCount",
                $"document.querySelector('.centers-count span, .centers-count label').innerText = '{text}';",
                true
            );
        }


        protected void btnSearch_Click(object sender, EventArgs e)
        {
            System.Diagnostics.Debug.WriteLine("Search button clicked");
            System.Diagnostics.Debug.WriteLine($"Search text: '{txtSearch.Text}'");
            System.Diagnostics.Debug.WriteLine($"Selected city: '{ddlRegion.SelectedValue}'");

            LoadCenters();
        }

        protected void ddlCity_SelectedIndexChanged(object sender, EventArgs e)
        {
            System.Diagnostics.Debug.WriteLine($"City dropdown changed to: '{ddlRegion.SelectedValue}'");
            LoadCenters();
        }

        protected void btnContactAgent_Click(object sender, EventArgs e)
        {
           
        }

        protected void btnFetchAgents_Click(object sender, EventArgs e)
        {
           
        }

      
    }
}