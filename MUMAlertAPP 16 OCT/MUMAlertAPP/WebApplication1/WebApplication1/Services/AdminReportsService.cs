using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using static WebApplication1.Models.ReportModels;

namespace WebApplication1.Services
{
    public class AdminReportsService : BaseService
    {
        
        public PregnantWomenOverview GetPregnantWomenOverview()
        {
            var overview = new PregnantWomenOverview();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();

                // Total pregnant women
                SqlCommand cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM PregnantWomen", conn);
                overview.TotalPregnantWomen = Convert.ToInt32(cmd.ExecuteScalar());

                // Count by trimester based on weeks
                cmd = new SqlCommand(@"
                    SELECT 
                        SUM(CASE WHEN Weeks <= 13 THEN 1 ELSE 0 END) AS FirstTrimester,
                        SUM(CASE WHEN Weeks > 13 AND Weeks <= 26 THEN 1 ELSE 0 END) AS SecondTrimester,
                        SUM(CASE WHEN Weeks > 26 THEN 1 ELSE 0 END) AS ThirdTrimester,
                        SUM(CASE WHEN Weeks >= 36 THEN 1 ELSE 0 END) AS HighRisk
                    FROM PregnantWomen", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    overview.FirstTrimester = reader["FirstTrimester"] != DBNull.Value ? Convert.ToInt32(reader["FirstTrimester"]) : 0;
                    overview.SecondTrimester = reader["SecondTrimester"] != DBNull.Value ? Convert.ToInt32(reader["SecondTrimester"]) : 0;
                    overview.ThirdTrimester = reader["ThirdTrimester"] != DBNull.Value ? Convert.ToInt32(reader["ThirdTrimester"]) : 0;
                    overview.HighRiskPregnancies = reader["HighRisk"] != DBNull.Value ? Convert.ToInt32(reader["HighRisk"]) : 0;
                }
                reader.Close();

                // New registrations this month (using UserID from PregnantWomen to join with User table)
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) 
                    FROM PregnantWomen pw
                    INNER JOIN [User] u ON pw.UserID = u.UserID
                    WHERE MONTH(u.DateRegistered) = MONTH(GETDATE()) 
                    AND YEAR(u.DateRegistered) = YEAR(GETDATE())", conn);

                try
                {
                    overview.NewRegistrationsThisMonth = Convert.ToInt32(cmd.ExecuteScalar());
                }
                catch
                {
                    overview.NewRegistrationsThisMonth = 0;
                }
            }

            return overview;
        }

        public List<PregnancyStageReport> GetPregnancyStageDistribution()
        {
            List<PregnancyStageReport> stages = new List<PregnancyStageReport>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        CASE 
                            WHEN Weeks <= 13 THEN 'First Trimester'
                            WHEN Weeks > 13 AND Weeks <= 26 THEN 'Second Trimester'
                            WHEN Weeks > 26 THEN 'Third Trimester'
                        END AS Stage,
                        COUNT(*) AS Total,
                        CASE 
                            WHEN Weeks <= 13 THEN 1
                            WHEN Weeks > 13 AND Weeks <= 26 THEN 14
                            WHEN Weeks > 26 THEN 27
                        END AS StartWeek,
                        CASE 
                            WHEN Weeks <= 13 THEN 13
                            WHEN Weeks > 13 AND Weeks <= 26 THEN 26
                            WHEN Weeks > 26 THEN 40
                        END AS EndWeek
                    FROM PregnantWomen
                    GROUP BY 
                        CASE 
                            WHEN Weeks <= 13 THEN 'First Trimester'
                            WHEN Weeks > 13 AND Weeks <= 26 THEN 'Second Trimester'
                            WHEN Weeks > 26 THEN 'Third Trimester'
                        END,
                        CASE 
                            WHEN Weeks <= 13 THEN 1
                            WHEN Weeks > 13 AND Weeks <= 26 THEN 14
                            WHEN Weeks > 26 THEN 27
                        END,
                        CASE 
                            WHEN Weeks <= 13 THEN 13
                            WHEN Weeks > 13 AND Weeks <= 26 THEN 26
                            WHEN Weeks > 26 THEN 40
                        END", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                int totalWomen = 0;

                while (reader.Read())
                {
                    totalWomen += Convert.ToInt32(reader["Total"]);
                }
                reader.Close();

                // Re-run query to calculate percentages
                reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    int count = Convert.ToInt32(reader["Total"]);
                    stages.Add(new PregnancyStageReport
                    {
                        TrimesterStage = reader["Stage"].ToString(),
                        TotalWomen = count,
                        WeekRangeStart = Convert.ToInt32(reader["StartWeek"]),
                        WeekRangeEnd = Convert.ToInt32(reader["EndWeek"]),
                        Percentage = totalWomen > 0 ? (decimal)count / totalWomen * 100 : 0
                    });
                }
                reader.Close();
            }

            return stages;
        }

        // ========================================
        // EMERGENCY EVENTS REPORTS
        // ========================================

        public EmergencyStatistics GetEmergencyStatistics()
        {
            var stats = new EmergencyStatistics();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();

                // Total emergencies
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM EmergencyEvents", conn);
                stats.TotalEmergencies = Convert.ToInt32(cmd.ExecuteScalar());

                // Pending emergencies
                cmd = new SqlCommand("SELECT COUNT(*) FROM EmergencyEvents WHERE Status = 'Pending'", conn);
                stats.PendingEmergencies = Convert.ToInt32(cmd.ExecuteScalar());

                // Completed emergencies
                cmd = new SqlCommand("SELECT COUNT(*) FROM EmergencyEvents WHERE Status = 'ArrivedAtHospital'", conn);
                stats.CompletedEmergencies = Convert.ToInt32(cmd.ExecuteScalar());

                // Today's emergencies
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM EmergencyEvents 
                    WHERE CAST(TriggeredAt AS DATE) = CAST(GETDATE() AS DATE)", conn);
                stats.EmergenciesToday = Convert.ToInt32(cmd.ExecuteScalar());

                // This week's emergencies
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM EmergencyEvents 
                    WHERE TriggeredAt >= DATEADD(DAY, -7, GETDATE())", conn);
                stats.EmergenciesThisWeek = Convert.ToInt32(cmd.ExecuteScalar());

                // This month's emergencies
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM EmergencyEvents 
                    WHERE MONTH(TriggeredAt) = MONTH(GETDATE()) 
                    AND YEAR(TriggeredAt) = YEAR(GETDATE())", conn);
                stats.EmergenciesThisMonth = Convert.ToInt32(cmd.ExecuteScalar());

                // Average response time (in minutes)
                cmd = new SqlCommand(@"
                    SELECT AVG(DATEDIFF(MINUTE, TriggeredAt, ArrivedAtHospitalAt))
                    FROM EmergencyEvents 
                    WHERE ArrivedAtHospitalAt IS NOT NULL", conn);

                object result = cmd.ExecuteScalar();
                stats.AverageResponseTimeMinutes = result != DBNull.Value ? Convert.ToDecimal(result) : 0;
            }

            return stats;
        }

        public List<EmergencyByStatus> GetEmergenciesByStatus()
        {
            List<EmergencyByStatus> statusList = new List<EmergencyByStatus>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT Status, COUNT(*) AS Count
                    FROM EmergencyEvents
                    GROUP BY Status", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                int total = 0;
                List<EmergencyByStatus> tempList = new List<EmergencyByStatus>();

                while (reader.Read())
                {
                    int count = Convert.ToInt32(reader["Count"]);
                    total += count;
                    tempList.Add(new EmergencyByStatus
                    {
                        Status = reader["Status"].ToString(),
                        Count = count
                    });
                }
                reader.Close();

                // Calculate percentages
                foreach (var item in tempList)
                {
                    item.Percentage = total > 0 ? (decimal)item.Count / total * 100 : 0;
                    statusList.Add(item);
                }
            }

            return statusList;
        }

        public List<EmergencyByPregnancyWeek> GetEmergenciesByPregnancyWeek()
        {
            List<EmergencyByPregnancyWeek> weekData = new List<EmergencyByPregnancyWeek>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        CASE 
                            WHEN pw.Weeks < 20 THEN 'Early (< 20 weeks)'
                            WHEN pw.Weeks >= 20 AND pw.Weeks < 28 THEN 'Mid (20-27 weeks)'
                            WHEN pw.Weeks >= 28 AND pw.Weeks < 37 THEN 'Late (28-36 weeks)'
                            WHEN pw.Weeks >= 37 THEN 'Full Term (37+ weeks)'
                        END AS WeekRange,
                        COUNT(*) AS EmergencyCount,
                        CASE 
                            WHEN pw.Weeks < 28 THEN 'Preterm Risk'
                            WHEN pw.Weeks >= 28 AND pw.Weeks < 37 THEN 'High Risk'
                            WHEN pw.Weeks >= 37 THEN 'Labor/Delivery'
                        END AS RiskLevel
                    FROM EmergencyEvents ee
                    INNER JOIN PregnantWomen pw ON ee.PregnantWomanID = pw.PregnantWomanID
                    GROUP BY 
                        CASE 
                            WHEN pw.Weeks < 20 THEN 'Early (< 20 weeks)'
                            WHEN pw.Weeks >= 20 AND pw.Weeks < 28 THEN 'Mid (20-27 weeks)'
                            WHEN pw.Weeks >= 28 AND pw.Weeks < 37 THEN 'Late (28-36 weeks)'
                            WHEN pw.Weeks >= 37 THEN 'Full Term (37+ weeks)'
                        END,
                        CASE 
                            WHEN pw.Weeks < 28 THEN 'Preterm Risk'
                            WHEN pw.Weeks >= 28 AND pw.Weeks < 37 THEN 'High Risk'
                            WHEN pw.Weeks >= 37 THEN 'Labor/Delivery'
                        END
                    ORDER BY MIN(pw.Weeks)", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    weekData.Add(new EmergencyByPregnancyWeek
                    {
                        WeekRange = reader["WeekRange"].ToString(),
                        EmergencyCount = Convert.ToInt32(reader["EmergencyCount"]),
                        RiskLevel = reader["RiskLevel"].ToString()
                    });
                }
                reader.Close();
            }

            return weekData;
        }

        public List<HighRiskEmergencyReport> GetHighRiskEmergencies()
        {
            List<HighRiskEmergencyReport> emergencies = new List<HighRiskEmergencyReport>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        ee.EmergencyID,
                        u.FirstName + ' ' + u.LastName AS PatientName,
                        pw.Weeks AS PregnancyWeek,
                        ee.TriggeredAt,
                        ee.Status,
                        CASE 
                            WHEN pw.Weeks < 28 THEN 'Preterm Emergency'
                            WHEN pw.Weeks >= 28 AND pw.Weeks < 37 THEN 'High Risk'
                            WHEN pw.Weeks >= 37 THEN 'Labor/Delivery'
                        END AS RiskCategory,
                        DATEDIFF(MINUTE, ee.TriggeredAt, COALESCE(ee.ArrivedAtHospitalAt, GETDATE())) AS ResponseTimeMinutes
                    FROM EmergencyEvents ee
                    INNER JOIN PregnantWomen pw ON ee.PregnantWomanID = pw.PregnantWomanID
                    INNER JOIN [User] u ON pw.UserID = u.UserID
                    WHERE pw.Weeks >= 28 OR ee.Status IN ('Pending', 'Accepted', 'Dispatched')
                    ORDER BY ee.TriggeredAt DESC", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    emergencies.Add(new HighRiskEmergencyReport
                    {
                        EmergencyID = Convert.ToInt32(reader["EmergencyID"]),
                        PatientName = reader["PatientName"].ToString(),
                        PregnancyWeek = Convert.ToInt32(reader["PregnancyWeek"]),
                        TriggeredAt = Convert.ToDateTime(reader["TriggeredAt"]),
                        Status = reader["Status"].ToString(),
                        RiskCategory = reader["RiskCategory"].ToString(),
                        ResponseTime = reader["ResponseTimeMinutes"] != DBNull.Value
                            ? TimeSpan.FromMinutes(Convert.ToInt32(reader["ResponseTimeMinutes"]))
                            : (TimeSpan?)null
                    });
                }
                reader.Close();
            }

            return emergencies;
        }

        // ========================================
        // COMMUNITY ENGAGEMENT REPORTS
        // ========================================

        public CommunityEngagementReport GetCommunityEngagement()
        {
            var report = new CommunityEngagementReport();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();

                // Total chats
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM CommunityChat", conn);
                report.TotalChats = Convert.ToInt32(cmd.ExecuteScalar());

                // Total posts (assuming Message field in CommunityChat represents posts)
                cmd = new SqlCommand("SELECT COUNT(*) FROM CommunityChat WHERE Message IS NOT NULL", conn);
                report.TotalPosts = Convert.ToInt32(cmd.ExecuteScalar());

                // Total replies
                cmd = new SqlCommand("SELECT COUNT(*) FROM CommunityChatReply", conn);
                report.TotalReplies = Convert.ToInt32(cmd.ExecuteScalar());

                // Active users today
                cmd = new SqlCommand(@"
                    SELECT COUNT(DISTINCT UserID) 
                    FROM CommunityChat 
                    WHERE CAST(DatePosted AS DATE) = CAST(GETDATE() AS DATE)", conn);
                report.ActiveUsersToday = Convert.ToInt32(cmd.ExecuteScalar());

                // Active users this week
                cmd = new SqlCommand(@"
                    SELECT COUNT(DISTINCT UserID) 
                    FROM CommunityChat 
                    WHERE DatePosted >= DATEADD(DAY, -7, GETDATE())", conn);
                report.ActiveUsersThisWeek = Convert.ToInt32(cmd.ExecuteScalar());

                // Average posts per user
                cmd = new SqlCommand(@"
                    SELECT 
                        CASE WHEN COUNT(DISTINCT UserID) > 0 
                        THEN CAST(COUNT(*) AS DECIMAL) / COUNT(DISTINCT UserID) 
                        ELSE 0 END
                    FROM CommunityChat", conn);
                report.AveragePostsPerUser = Convert.ToDecimal(cmd.ExecuteScalar());

                // Average replies per post
                cmd = new SqlCommand(@"
                    SELECT 
                        CASE WHEN COUNT(DISTINCT cc.CommunityChatID) > 0 
                        THEN CAST(COUNT(ccr.ReplyID) AS DECIMAL) / COUNT(DISTINCT cc.CommunityChatID) 
                        ELSE 0 END
                    FROM CommunityChat cc
                    LEFT JOIN CommunityChatReply ccr ON cc.CommunityChatID = ccr.CommunityChatID", conn);
                report.AverageRepliesPerPost = Convert.ToDecimal(cmd.ExecuteScalar());
            }

            return report;
        }

        public List<PopularTopicsReport> GetPopularTopics()
        {
            List<PopularTopicsReport> topics = new List<PopularTopicsReport>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT TOP 10
                        cc.CommunityChatID,
                        cc.Message AS ChatTopic,
                        COUNT(DISTINCT ccr.ReplyID) AS ReplyCount,
                        COUNT(DISTINCT ccr.UserID) AS UniqueParticipants,
                        MAX(COALESCE(ccr.DatePosted, cc.DatePosted)) AS LastActivity
                    FROM CommunityChat cc
                    LEFT JOIN CommunityChatReply ccr ON cc.CommunityChatID = ccr.CommunityChatID
                    GROUP BY cc.CommunityChatID, cc.Message
                    ORDER BY ReplyCount DESC, UniqueParticipants DESC", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    topics.Add(new PopularTopicsReport
                    {
                        ChatID = Convert.ToInt32(reader["CommunityChatID"]),
                        ChatTopic = reader["ChatTopic"]?.ToString()?.Substring(0, Math.Min(50, reader["ChatTopic"].ToString().Length)) + "...",
                        PostCount = 1,
                        ReplyCount = Convert.ToInt32(reader["ReplyCount"]),
                        UniqueParticipants = Convert.ToInt32(reader["UniqueParticipants"]),
                        LastActivity = Convert.ToDateTime(reader["LastActivity"])
                    });
                }
                reader.Close();
            }

            return topics;
        }

        // ========================================
        // USER DOWNLOADS REPORTS
        // ========================================

        public DownloadStatistics GetDownloadStatistics()
        {
            var stats = new DownloadStatistics();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();

                // Total downloads
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM UserDownloads", conn);
                stats.TotalDownloads = Convert.ToInt32(cmd.ExecuteScalar());

                // Downloads today
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM UserDownloads 
                    WHERE CAST(DownloadDate AS DATE) = CAST(GETDATE() AS DATE)", conn);
                stats.DownloadsToday = Convert.ToInt32(cmd.ExecuteScalar());

                // Downloads this week
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM UserDownloads 
                    WHERE DownloadDate >= DATEADD(DAY, -7, GETDATE())", conn);
                stats.DownloadsThisWeek = Convert.ToInt32(cmd.ExecuteScalar());

                // Downloads this month
                cmd = new SqlCommand(@"
                    SELECT COUNT(*) FROM UserDownloads 
                    WHERE MONTH(DownloadDate) = MONTH(GETDATE()) 
                    AND YEAR(DownloadDate) = YEAR(GETDATE())", conn);
                stats.DownloadsThisMonth = Convert.ToInt32(cmd.ExecuteScalar());

                // Most popular trimester
                cmd = new SqlCommand(@"
                    SELECT TOP 1 Trimester 
                    FROM UserDownloads 
                    GROUP BY Trimester 
                    ORDER BY COUNT(*) DESC", conn);
                object trimester = cmd.ExecuteScalar();
                stats.MostPopularTrimester = trimester != null ? trimester.ToString() : "N/A";

                // Unique users downloading
                cmd = new SqlCommand("SELECT COUNT(DISTINCT UserID) FROM UserDownloads", conn);
                stats.UniqueUsersDownloading = Convert.ToInt32(cmd.ExecuteScalar());
            }

            return stats;
        }

        public List<DownloadsByTrimester> GetDownloadsByTrimester()
        {
            List<DownloadsByTrimester> downloads = new List<DownloadsByTrimester>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        Trimester,
                        COUNT(*) AS DownloadCount
                    FROM UserDownloads
                    GROUP BY Trimester", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                int total = 0;
                List<DownloadsByTrimester> tempList = new List<DownloadsByTrimester>();

                while (reader.Read())
                {
                    int count = Convert.ToInt32(reader["DownloadCount"]);
                    total += count;
                    tempList.Add(new DownloadsByTrimester
                    {
                        Trimester = reader["Trimester"].ToString(),
                        DownloadCount = count
                    });
                }
                reader.Close();

                // Calculate percentages
                foreach (var item in tempList)
                {
                    item.Percentage = total > 0 ? (decimal)item.DownloadCount / total * 100 : 0;
                    downloads.Add(item);
                }
            }

            return downloads;
        }

        public List<DownloadsByPregnancyWeek> GetDownloadsByPregnancyWeek()
        {
            List<DownloadsByPregnancyWeek> weekData = new List<DownloadsByPregnancyWeek>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        CASE 
                            WHEN pw.Weeks <= 13 THEN '1-13'
                            WHEN pw.Weeks > 13 AND pw.Weeks <= 26 THEN '14-26'
                            WHEN pw.Weeks > 26 THEN '27-40'
                        END AS WeekRange,
                        COUNT(ud.DownloadID) AS DownloadCount,
                        ud.Trimester AS MostDownloadedContent
                    FROM UserDownloads ud
                    INNER JOIN PregnantWomen pw ON ud.UserID = pw.UserID
                    GROUP BY 
                        CASE 
                            WHEN pw.Weeks <= 13 THEN '1-13'
                            WHEN pw.Weeks > 13 AND pw.Weeks <= 26 THEN '14-26'
                            WHEN pw.Weeks > 26 THEN '27-40'
                        END,
                        ud.Trimester", conn);

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    weekData.Add(new DownloadsByPregnancyWeek
                    {
                        WeekRange = reader["WeekRange"].ToString(),
                        DownloadCount = Convert.ToInt32(reader["DownloadCount"]),
                        MostDownloadedContent = reader["MostDownloadedContent"].ToString()
                    });
                }
                reader.Close();
            }

            return weekData;
        }
    }
}
