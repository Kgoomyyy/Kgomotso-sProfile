using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Services;
using System.Linq;

namespace WebApplication1
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        private EmergencyRepository _emergencyRepo = new EmergencyRepository();
        private PregnantWomenService _pregnantWomenService = new PregnantWomenService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            lblUserName.Text = Convert.ToString(Session["UserName"]);

            if (!IsPostBack)
            {
                LoadPregnancyProgress(userId);
                LoadCommunityPosts();
                LoadAppointments(userId);
                LoadTips();
                LoadTotalPregnantWomen();


                LoadDownloads(userId);
                CheckAndDisplayActiveEmergency(userId);
            }
        }

        /// <summary>
        /// Check if user has active emergency and update button accordingly
        /// </summary>
        private void CheckAndDisplayActiveEmergency(int userId)
        {
            // Get PregnantWomanID from UserID
            int pregnantWomanId = _pregnantWomenService.GetPregnantWomanIdByUserId(userId);

            if (pregnantWomanId == 0)
            {
                // User doesn't have a pregnancy profile yet
                btnEmergency.Enabled = false;
                btnEmergency.Text = "⚠️ Complete Profile First";
                btnEmergency.CssClass = "btn btn-secondary mt-3";
                ViewState["PregnantWomanID"] = null;
                ViewState["ActiveEmergencyId"] = null;
                return;
            }

            // Store PregnantWomanID in ViewState for use in click handler
            ViewState["PregnantWomanID"] = pregnantWomanId;

            // Check for any active emergency (any status except 'ArrivedAtHospital')
            var activeEmergency = _emergencyRepo.GetActiveEmergencyForUser(pregnantWomanId);

            if (activeEmergency != null)
            {
                // User has active emergency - change button appearance based on status
                btnEmergency.Enabled = true;
                ViewState["ActiveEmergencyId"] = activeEmergency.EmergencyID;

                // Customize button text based on emergency status
                switch (activeEmergency.Status)
                {
                    case "Pending":
                        btnEmergency.Text = "🚨 View Emergency (Waiting for Response)";
                        btnEmergency.CssClass = "btn btn-warning mt-3";
                        break;
                    case "Accepted":
                        btnEmergency.Text = "🚑 View Emergency (Accepted)";
                        btnEmergency.CssClass = "btn btn-info mt-3";
                        break;
                    case "Dispatched":
                        btnEmergency.Text = "🚑 View Emergency (Ambulance En Route)";
                        btnEmergency.CssClass = "btn btn-primary mt-3";
                        break;
                    case "ArrivedAtPatient":
                        btnEmergency.Text = "🚑 View Emergency (Ambulance At Location)";
                        btnEmergency.CssClass = "btn btn-success mt-3";
                        break;
                    default:
                        btnEmergency.Text = "🚑 View Active Emergency";
                        btnEmergency.CssClass = "btn btn-warning mt-3";
                        break;
                }
            }
            else
            {
                // No active emergency - normal trigger button
                btnEmergency.Enabled = true;
                btnEmergency.Text = "🚨 Trigger Emergency";
                btnEmergency.CssClass = "btn btn-danger mt-3";
                ViewState["ActiveEmergencyId"] = null;
            }
        }

        /// <summary>
        /// Emergency button click handler
        /// </summary>
        protected void btnEmergency_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            // Get PregnantWomanID from ViewState (already loaded in Page_Load)
            if (ViewState["PregnantWomanID"] == null)
            {
                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "profileError",
                    "alert('Please complete your pregnancy profile first before triggering an emergency.');",
                    true
                );
                return;
            }

            int pregnantWomanId = Convert.ToInt32(ViewState["PregnantWomanID"]);

            // Check if there's an active emergency stored in ViewState
            if (ViewState["ActiveEmergencyId"] != null)
            {
                // User clicked "View Active Emergency" - redirect to existing emergency
                int activeEmergencyId = Convert.ToInt32(ViewState["ActiveEmergencyId"]);
                Response.Redirect($"EmergencyTracking.aspx?id={activeEmergencyId}");
                return;
            }

            // Double-check database for ANY active emergency (not yet arrived at hospital)
            var existingEmergency = _emergencyRepo.GetActiveEmergencyForUser(pregnantWomanId);

            if (existingEmergency != null)
            {
                // Redirect to existing emergency tracking page
                Response.Redirect($"EmergencyTracking.aspx?id={existingEmergency.EmergencyID}");
                return;
            }

            // No active emergency exists - create a new one using PregnantWomanID
            try
            {
                // This method inserts: PregnantWomanID, TriggeredAt=NOW, Status='Pending'
                int newEmergencyId = _emergencyRepo.TriggerEmergency(pregnantWomanId);

                if (newEmergencyId > 0)
                {
                    // Successfully created emergency - redirect to tracking page
                    Response.Redirect($"EmergencyTracking.aspx?id={newEmergencyId}");
                }
                else
                {
                    // Failed to create emergency
                    ClientScript.RegisterStartupScript(
                        this.GetType(),
                        "emergencyError",
                        "alert('Failed to trigger emergency. Please try again or call emergency services directly.');",
                        true
                    );
                }
            }
            catch (Exception ex)
            {
                // Log error and show user-friendly message
                System.Diagnostics.Debug.WriteLine($"Emergency trigger error: {ex.Message}");

                ClientScript.RegisterStartupScript(
                    this.GetType(),
                    "emergencyError",
                    "alert('An error occurred. Please call emergency services directly at your local emergency number.');",
                    true
                );
            }
        }

        private void LoadPregnancyProgress(int userId)
        {
            PregnancyService pregnancyService = new PregnancyService();
            var weeks = pregnancyService.GetWeeksByUserId(userId);

            if (weeks.HasValue)
            {
                int currentWeek = weeks.Value;
                lblCurrentWeek.Text = currentWeek.ToString();
                lblWeeksPregnant.Text = currentWeek.ToString();

                int daysToGo = Math.Max(0, (40 - currentWeek) * 7);
                lblDaysToGo.Text = daysToGo.ToString();

                // Trimester calculation
                if (currentWeek <= 13)
                    lblTrimester.Text = "First Trimester";
                else if (currentWeek <= 26)
                    lblTrimester.Text = "Second Trimester";
                else
                    lblTrimester.Text = "Third Trimester";

                // Progress bar
                int progressPercent = (int)((currentWeek / 40.0) * 100);
                progressBar.Style["width"] = progressPercent + "%";
                progressBar.Attributes["aria-valuenow"] = currentWeek.ToString();
            }
            else
            {
                lblCurrentWeek.Text = "0";
                lblWeeksPregnant.Text = "0";
                lblDaysToGo.Text = "N/A";
                lblTrimester.Text = "Not set";
            }
        }

        private void LoadCommunityPosts()
        {
            var posts = new List<dynamic>
            {
                new { Username = "Lindiwe", PostContent = "Any advice for week 20?", ReplyCount = 5, TimeAgo = "2h ago" },
                new { Username = "Amanda", PostContent = "First ultrasound today! 💖", ReplyCount = 8, TimeAgo = "1d ago" }
            };

            if (posts.Count > 0)
            {
                rptCommunityPosts.DataSource = posts;
                rptCommunityPosts.DataBind();
                communityLoading.Visible = false;
            }
            else
            {
                communityLoading.InnerText = "No community posts available.";
            }
        }

        private void LoadAppointments(int userId)
        {
            AppointmentService appointmentService = new AppointmentService();

            // Get all user appointments
            var allAppointments = appointmentService.GetAppointmentsByUser(userId);

            // Filter to show only appointments that are in the future
            var upcomingAppointments = allAppointments
                .Where(a => a.Date.Add(a.Time) >= DateTime.Now)
                .ToList();

            // SET THE CARD NUMBER
            lblUpcomingAppointments.Text = upcomingAppointments.Count.ToString();
        }

        private void LoadTips()
        {
            var tips = new List<dynamic>
            {
                new { TipIcon = "💧", TipTitle = "Stay Hydrated", TipContent = "Drink at least 8 glasses of water daily." },
                new { TipIcon = "🥦", TipTitle = "Eat Healthy", TipContent = "Include leafy greens and proteins in your diet." }
            };

            if (tips.Count > 0)
            {
                rptTips.DataSource = tips;
                rptTips.DataBind();
                tipsLoading.Visible = false;
            }
            else
            {
                tipsLoading.InnerText = "No tips available for now.";
            }
        }

        private void LoadDownloads(int userId)
        {
            DownloadService downloadService = new DownloadService();
            var downloads = downloadService.GetDownloadsByUser(userId);

            // Count all downloaded trimester tips
            int count = downloads.Count;

            // Update the card
            lblTipsReceived.Text = count.ToString();
        }

        private void LoadTotalPregnantWomen()
        {
            PregnantWomenService service = new PregnantWomenService();
            int total = service.GetTotalPregnantWomen();
            lblCommunityFriends.Text = total.ToString();
        }
    }
}