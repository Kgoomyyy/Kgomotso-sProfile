using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;
using Newtonsoft.Json;
using WebApplication1.Models;
using WebApplication1.Services;


namespace WebApplication1
{
    public partial class WebForm25 : System.Web.UI.Page
    {
       
        private AdminReportsService _reportsService = new AdminReportsService();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if user is admin
            if (Session["UserID"] == null || Session["RoleID"] == null || Convert.ToInt32(Session["RoleID"]) != 1)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadAllReports();
            }
        }

        private void LoadAllReports()
        {
            LoadPregnancyReports();
            LoadEmergencyReports();
            LoadCommunityReports();
            LoadDownloadReports();
            LoadQuickStatistics();
        }

        // ========================================
        // QUICK STATISTICS
        // ========================================

        private void LoadQuickStatistics()
        {
            // Pregnancy stats
            var pregnancyOverview = _reportsService.GetPregnantWomenOverview();
            lblTotalWomen.Text = pregnancyOverview.TotalPregnantWomen.ToString();
            lblNewThisMonth.Text = pregnancyOverview.NewRegistrationsThisMonth.ToString();

            // Emergency stats
            var emergencyStats = _reportsService.GetEmergencyStatistics();
            lblTotalEmergencies.Text = emergencyStats.TotalEmergencies.ToString();
            lblEmergenciesToday.Text = emergencyStats.EmergenciesToday.ToString();

            // Community stats
            var communityStats = _reportsService.GetCommunityEngagement();
            lblTotalPosts.Text = communityStats.TotalPosts.ToString();
            lblActiveUsers.Text = communityStats.ActiveUsersThisWeek.ToString();

            // Download stats
            var downloadStats = _reportsService.GetDownloadStatistics();
            lblTotalDownloads.Text = downloadStats.TotalDownloads.ToString();
            lblDownloadsToday.Text = downloadStats.DownloadsToday.ToString();
        }

        // ========================================
        // PREGNANCY REPORTS
        // ========================================

        private void LoadPregnancyReports()
        {
            // Get pregnancy stage distribution
            var stages = _reportsService.GetPregnancyStageDistribution();
            
            // Bind to GridView
            gvPregnancyStages.DataSource = stages;
            gvPregnancyStages.DataBind();

            // Serialize data for JavaScript charts
            hfPregnancyData.Value = JsonConvert.SerializeObject(stages);
        }

        // ========================================
        // EMERGENCY REPORTS
        // ========================================

        private void LoadEmergencyReports()
        {
            // Get emergency status distribution
            var statusData = _reportsService.GetEmergenciesByStatus();
            hfEmergencyStatusData.Value = JsonConvert.SerializeObject(statusData);

            // Get emergencies by pregnancy week
            var weekData = _reportsService.GetEmergenciesByPregnancyWeek();
            hfEmergencyWeekData.Value = JsonConvert.SerializeObject(weekData);

            // Get high-risk emergencies
            var highRisk = _reportsService.GetHighRiskEmergencies();
            gvHighRiskEmergencies.DataSource = highRisk;
            gvHighRiskEmergencies.DataBind();
        }

        // ========================================
        // COMMUNITY REPORTS
        // ========================================

        private void LoadCommunityReports()
        {
            var engagement = _reportsService.GetCommunityEngagement();
            
            // Set community statistics
            lblCommunityChats.Text = engagement.TotalChats.ToString();
            lblCommunityReplies.Text = engagement.TotalReplies.ToString();
            lblAvgPosts.Text = engagement.AveragePostsPerUser.ToString("F1");
            lblAvgReplies.Text = engagement.AverageRepliesPerPost.ToString("F1");

            // Get popular topics
            var topics = _reportsService.GetPopularTopics();
            gvPopularTopics.DataSource = topics;
            gvPopularTopics.DataBind();
        }

        // ========================================
        // DOWNLOAD REPORTS
        // ========================================

        private void LoadDownloadReports()
        {
            // Get download statistics
            var downloadStats = _reportsService.GetDownloadStatistics();
            lblPopularTrimester.Text = downloadStats.MostPopularTrimester;
            lblUniqueDownloaders.Text = downloadStats.UniqueUsersDownloading.ToString();
            lblDownloadsWeek.Text = downloadStats.DownloadsThisWeek.ToString();
            lblDownloadsMonth.Text = downloadStats.DownloadsThisMonth.ToString();

            // Get downloads by trimester
            var trimesterData = _reportsService.GetDownloadsByTrimester();
            hfDownloadsData.Value = JsonConvert.SerializeObject(trimesterData);

            // Get downloads by pregnancy week
            var weekData = _reportsService.GetDownloadsByPregnancyWeek();
            hfDownloadsWeekData.Value = JsonConvert.SerializeObject(weekData);
            
            gvDownloadsByWeek.DataSource = weekData;
            gvDownloadsByWeek.DataBind();
        }

        // ========================================
        // HELPER METHODS FOR STYLING
        // ========================================

        protected string GetRiskClass(string riskCategory)
        {
            if (riskCategory == null) return "risk-low";

            if (riskCategory.Contains("Preterm"))
                return "risk-high";
            else if (riskCategory.Contains("High Risk"))
                return "risk-medium";
            else
                return "risk-low";
        }

        protected string GetStatusBadgeClass(string status)
        {
            if (status == null) return "badge-secondary";

            switch (status)
            {
                case "Pending":
                    return "badge-warning";
                case "Accepted":
                    return "badge-info";
                case "Dispatched":
                    return "badge-info";
                case "ArrivedAtPatient":
                    return "badge-success";
                case "ArrivedAtHospital":
                    return "badge-secondary";
                default:
                    return "badge-secondary";
            }
        }
    }
    
}