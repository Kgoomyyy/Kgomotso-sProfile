using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.Services;
using System.Web.Script.Services;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm17 : System.Web.UI.Page
    {
        private EmergencyRepository _emergencyRepo = new EmergencyRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is logged in
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                // Display provider name in header
                if (Session["UserName"] != null)
                {
                    lblProviderName.Text = Session["UserName"].ToString();
                }

                LoadPendingEmergencies();
            }
        }

        private void LoadPendingEmergencies()
        {
            var emergencies = _emergencyRepo.GetAllEmergencies();
            gvEmergencies.DataSource = emergencies;
            gvEmergencies.DataBind();
        }

        protected void gvEmergencies_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int emergencyId = Convert.ToInt32(e.CommandArgument);
            int providerId = Convert.ToInt32(Session["UserID"]);

            switch (e.CommandName)
            {
                case "Accept":
                    // Use new method that initializes ambulance at hospital
                    _emergencyRepo.AcceptEmergencyWithHospitalLocation(emergencyId, providerId);
                    break;
                case "Dispatch":
                    _emergencyRepo.DispatchEmergency(emergencyId);
                    break;
                case "ArrivePatient":
                    _emergencyRepo.ArriveAtPatient(emergencyId);
                    break;
                case "ArriveHospital":
                    _emergencyRepo.ArriveAtHospital(emergencyId);
                    break;
            }

            LoadPendingEmergencies();
        }

        protected void gvEmergencies_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                var emergency = (EmergencyEvent)e.Row.DataItem;
                Button btnAccept = (Button)e.Row.FindControl("btnAccept");
                Button btnDispatch = (Button)e.Row.FindControl("btnDispatch");
                Button btnArrivePatient = (Button)e.Row.FindControl("btnArrivePatient");
                Button btnArriveHospital = (Button)e.Row.FindControl("btnArriveHospital");

                btnAccept.Visible = false;
                btnDispatch.Visible = false;
                btnArrivePatient.Visible = false;
                btnArriveHospital.Visible = false;

                switch (emergency.Status)
                {
                    case "Pending":
                        if (!emergency.AssignedProviderID.HasValue)
                        {
                            btnAccept.Visible = true;
                        }
                        break;
                    case "Accepted":
                        btnDispatch.Visible = true;
                        break;
                    case "Dispatched":
                        btnArrivePatient.Visible = true;
                        break;
                    case "ArrivedAtPatient":
                        btnArriveHospital.Visible = true;
                        break;
                    case "ArrivedAtHospital":
                        e.Row.Cells[3].Text = "Service Complete";
                        break;
                }
            }
        }

        // ==========================================
        // WEB METHODS FOR AJAX CALLS
        // ==========================================

        /// <summary>
        /// Update ambulance location via AJAX
        /// </summary>
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static bool UpdateAmbulanceLocation(int emergencyId, double latitude, double longitude)
        {
            try
            {
                // Validate coordinates
                if (latitude < -90 || latitude > 90)
                {
                    throw new ArgumentException("Invalid latitude");
                }

                if (longitude < -180 || longitude > 180)
                {
                    throw new ArgumentException("Invalid longitude");
                }

                // Log for debugging
                System.Diagnostics.Debug.WriteLine($"UpdateAmbulanceLocation called: EmergencyID={emergencyId}, Lat={latitude}, Lng={longitude}");

                // Update in database
                EmergencyRepository repo = new EmergencyRepository();
                repo.UpdateAmbulanceLocation(emergencyId, latitude, longitude);

                System.Diagnostics.Debug.WriteLine("Ambulance location updated successfully");
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in UpdateAmbulanceLocation: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"Stack trace: {ex.StackTrace}");
                throw;
            }
        }

        /// <summary>
        /// Get emergency status via AJAX
        /// </summary>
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
                    return Newtonsoft.Json.JsonConvert.SerializeObject(emergency);
                }

                return null;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in GetEmergencyStatus: {ex.Message}");
                throw;
            }
        }
    }
}