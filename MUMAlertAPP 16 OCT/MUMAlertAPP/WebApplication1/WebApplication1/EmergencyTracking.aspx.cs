using System;
using System.Web.UI;
using System.Web.Services;
using System.Web.Script.Services;
using Newtonsoft.Json;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm16 : System.Web.UI.Page
    {
        private EmergencyRepository _emergencyRepo = new EmergencyRepository();
        private PregnantWomenService _pregnantWomenService = new PregnantWomenService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadActiveEmergency();
            }
        }

        private void LoadActiveEmergency()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            // CRITICAL FIX: Convert UserID to PregnantWomanID
            int pregnantWomanId = _pregnantWomenService.GetPregnantWomanIdByUserId(userId);

            if (pregnantWomanId == 0)
            {
                hfEmergencyData.Value = "";
                return;
            }

            // Check if emergency ID is provided in query string
            EmergencyEvent emergency = null;

            if (!string.IsNullOrEmpty(Request.QueryString["id"]))
            {
                int emergencyId;
                if (int.TryParse(Request.QueryString["id"], out emergencyId))
                {
                    emergency = _emergencyRepo.GetEmergencyById(emergencyId);
                }
            }
            else
            {
                // No ID in query string, get active emergency for this pregnant woman
                emergency = _emergencyRepo.GetActiveEmergencyForUser(pregnantWomanId);
            }

            if (emergency != null)
            {
                hfEmergencyData.Value = JsonConvert.SerializeObject(emergency);
            }
            else
            {
                hfEmergencyData.Value = "";
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static string GetEmergencyStatus(int emergencyId)
        {
            try
            {
                EmergencyRepository repo = new EmergencyRepository();
                var emergency = repo.GetEmergencyById(emergencyId);

                if (emergency != null)
                {
                    return JsonConvert.SerializeObject(emergency);
                }

                return null;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error getting emergency status: {ex.Message}");
                return null;
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static bool UpdatePatientLocation(int emergencyId, double latitude, double longitude)
        {
            try
            {
                EmergencyRepository repo = new EmergencyRepository();
                repo.UpdatePatientCoordinates(emergencyId, latitude, longitude);
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error updating patient location: {ex.Message}");
                return false;
            }
        }
    }
}