using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.Models
{
    public class ReportModels
    {
        // ========================================
        // PREGNANT WOMEN STATISTICS MODELS
        // ========================================

        public class PregnancyStageReport
        {
            public string TrimesterStage { get; set; }
            public int TotalWomen { get; set; }
            public int WeekRangeStart { get; set; }
            public int WeekRangeEnd { get; set; }
            public decimal Percentage { get; set; }
        }

        public class PregnantWomenOverview
        {
            public int TotalPregnantWomen { get; set; }
            public int FirstTrimester { get; set; }
            public int SecondTrimester { get; set; }
            public int ThirdTrimester { get; set; }
            public int HighRiskPregnancies { get; set; } // Week 36+
            public int NewRegistrationsThisMonth { get; set; }
        }

        // ========================================
        // EMERGENCY EVENTS REPORTS
        // ========================================

        public class EmergencyStatistics
        {
            public int TotalEmergencies { get; set; }
            public int PendingEmergencies { get; set; }
            public int CompletedEmergencies { get; set; }
            public int EmergenciesToday { get; set; }
            public int EmergenciesThisWeek { get; set; }
            public int EmergenciesThisMonth { get; set; }
            public decimal AverageResponseTimeMinutes { get; set; }
        }

        public class EmergencyByStatus
        {
            public string Status { get; set; }
            public int Count { get; set; }
            public decimal Percentage { get; set; }
        }

        public class EmergencyByPregnancyWeek
        {
            public string WeekRange { get; set; }
            public int EmergencyCount { get; set; }
            public string RiskLevel { get; set; }
            public List<string> CommonReasons { get; set; }
        }

        public class EmergencyTrendReport
        {
            public DateTime Date { get; set; }
            public int EmergencyCount { get; set; }
            public int ResolvedCount { get; set; }
            public decimal AverageResponseTime { get; set; }
        }

        public class HighRiskEmergencyReport
        {
            public int EmergencyID { get; set; }
            public string PatientName { get; set; }
            public int PregnancyWeek { get; set; }
            public DateTime TriggeredAt { get; set; }
            public string Status { get; set; }
            public string RiskCategory { get; set; } // "Labor", "Preterm", "Complications"
            public TimeSpan? ResponseTime { get; set; }
        }

        // ========================================
        // COMMUNITY ENGAGEMENT REPORTS
        // ========================================

        public class CommunityEngagementReport
        {
            public int TotalChats { get; set; }
            public int TotalPosts { get; set; }
            public int TotalReplies { get; set; }
            public int ActiveUsersToday { get; set; }
            public int ActiveUsersThisWeek { get; set; }
            public decimal AveragePostsPerUser { get; set; }
            public decimal AverageRepliesPerPost { get; set; }
        }

        public class PopularTopicsReport
        {
            public int ChatID { get; set; }
            public string ChatTopic { get; set; }
            public int PostCount { get; set; }
            public int ReplyCount { get; set; }
            public int UniqueParticipants { get; set; }
            public DateTime LastActivity { get; set; }
        }

        public class UserEngagementReport
        {
            public string UserName { get; set; }
            public int PregnancyWeek { get; set; }
            public int PostsCreated { get; set; }
            public int RepliesGiven { get; set; }
            public DateTime LastActive { get; set; }
            public string EngagementLevel { get; set; } // "High", "Medium", "Low"
        }

        // ========================================
        // USER DOWNLOADS REPORTS
        // ========================================

        public class DownloadStatistics
        {
            public int TotalDownloads { get; set; }
            public int DownloadsToday { get; set; }
            public int DownloadsThisWeek { get; set; }
            public int DownloadsThisMonth { get; set; }
            public string MostPopularTrimester { get; set; }
            public int UniqueUsersDownloading { get; set; }
        }

        public class DownloadsByTrimester
        {
            public string Trimester { get; set; }
            public int DownloadCount { get; set; }
            public decimal Percentage { get; set; }
            public List<string> TopTopics { get; set; }
        }

        public class DownloadsByPregnancyWeek
        {
            public int PregnancyWeek { get; set; }
            public string WeekRange { get; set; }
            public int DownloadCount { get; set; }
            public string MostDownloadedContent { get; set; }
            public decimal AverageDownloadsPerUser { get; set; }
        }

        public class ContentPopularityReport
        {
            public string ContentTitle { get; set; }
            public string Trimester { get; set; }
            public int TotalDownloads { get; set; }
            public int UniqueUsers { get; set; }
            public DateTime LastDownloaded { get; set; }
            public decimal PopularityScore { get; set; }
        }

        public class DownloadTrendReport
        {
            public DateTime Date { get; set; }
            public int DownloadCount { get; set; }
            public string MostActiveWeekRange { get; set; }
        }

        // ========================================
        // COMPREHENSIVE DASHBOARD OVERVIEW
        // ========================================

        public class AdminDashboardOverview
        {
            public PregnantWomenOverview PregnancyStats { get; set; }
            public EmergencyStatistics EmergencyStats { get; set; }
            public CommunityEngagementReport CommunityStats { get; set; }
            public DownloadStatistics DownloadStats { get; set; }
            public List<string> RecentAlerts { get; set; }
            public List<string> SystemInsights { get; set; }
        }
    }
}