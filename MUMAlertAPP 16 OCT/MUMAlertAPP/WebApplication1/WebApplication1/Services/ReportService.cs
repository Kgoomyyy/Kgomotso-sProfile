using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class ReportService : BaseService
    {
        public List<ReportDetails> GetReportsWithFilters(string status = null, string priority = null,
            string reportType = null, string searchText = null)
        {
            List<ReportDetails> reports = new List<ReportDetails>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("sp_GetReportsWithFilters", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@Status", (object)status ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@Priority", (object)priority ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@ReportType", (object)reportType ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@SearchText", (object)searchText ?? DBNull.Value);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            reports.Add(new ReportDetails
                            {
                                ReportID = Convert.ToInt32(reader["ReportID"]),
                                CommunityChatID = Convert.ToInt32(reader["CommunityChatID"]),
                                ReporterUserID = Convert.ToInt32(reader["ReporterUserID"]),
                                ReporterName = reader["ReporterName"].ToString(),
                                ReporterEmail = reader["ReporterEmail"].ToString(),
                                ReportReason = reader["ReportReason"].ToString(),
                                ReportDescription = reader["ReportDescription"].ToString(),
                                Priority = reader["Priority"].ToString(),
                                Status = reader["Status"].ToString(),
                                DateReported = Convert.ToDateTime(reader["DateReported"]),
                                ReviewedBy = reader["ReviewedBy"] != DBNull.Value ? Convert.ToInt32(reader["ReviewedBy"]) : (int?)null,
                                ReviewedDate = reader["ReviewedDate"] != DBNull.Value ? Convert.ToDateTime(reader["ReviewedDate"]) : (DateTime?)null,
                                AdminNotes = reader["AdminNotes"].ToString(),
                                ActionTaken = reader["ActionTaken"].ToString(),
                                MessageContent = reader["MessageContent"].ToString(),
                                ReportedUserID = Convert.ToInt32(reader["ReportedUserID"]),
                                ReportedUserName = reader["ReportedUserName"].ToString(),
                                ReportedUserEmail = reader["ReportedUserEmail"].ToString(),
                                MessageDate = Convert.ToDateTime(reader["MessageDate"]),
                                ReviewedByName = reader["ReviewedByName"].ToString()
                            });
                        }
                    }
                }
            }
            return reports;
        }

        public ReportStatistics GetReportStatistics()
        {
            var stats = new ReportStatistics();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("sp_GetReportStatistics", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            stats.PendingCount = Convert.ToInt32(reader["PendingCount"]);
                            stats.ReviewedCount = Convert.ToInt32(reader["ReviewedCount"]);
                            stats.DismissedCount = Convert.ToInt32(reader["DismissedCount"]);
                            stats.EscalatedCount = Convert.ToInt32(reader["EscalatedCount"]);
                            stats.WeeklyReports = Convert.ToInt32(reader["WeeklyReports"]);
                            stats.MonthlyReports = Convert.ToInt32(reader["MonthlyReports"]);
                        }
                    }
                }
            }

            return stats;
        }

        public bool UpdateReportStatus(int reportId, string status, int adminUserId,
            string adminNotes = null, string actionTaken = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("sp_UpdateReportStatus", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@ReportID", reportId);
                    cmd.Parameters.AddWithValue("@Status", status);
                    cmd.Parameters.AddWithValue("@AdminUserID", adminUserId);
                    cmd.Parameters.AddWithValue("@AdminNotes", (object)adminNotes ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@ActionTaken", (object)actionTaken ?? DBNull.Value);

                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public bool SendUserAlert(int userId, string alertType, string alertTitle,
            string alertMessage, int createdBy, int? relatedReportId = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("sp_SendUserAlert", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@AlertType", alertType);
                    cmd.Parameters.AddWithValue("@AlertTitle", alertTitle);
                    cmd.Parameters.AddWithValue("@AlertMessage", alertMessage);
                    cmd.Parameters.AddWithValue("@CreatedBy", createdBy);
                    cmd.Parameters.AddWithValue("@RelatedReportID", (object)relatedReportId ?? DBNull.Value);

                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public ReportDetails GetReportById(int reportId)
        {
            var reports = GetReportsWithFilters();
            return reports.Find(r => r.ReportID == reportId);
        }

        public void ReportMessage(int messageId, int userId, string reason, string description = null)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO CommunityChatReport (CommunityChatID, ReporterUserID, ReportReason, ReportDescription, DateReported, Status, Priority)
                      VALUES (@MessageID, @UserID, @ReportReason, @ReportDescription, @DateReported, @Status, @Priority)", conn))
                {
                    cmd.Parameters.AddWithValue("@MessageID", messageId);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@ReportReason", reason);
                    cmd.Parameters.AddWithValue("@ReportDescription", (object)description ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@DateReported", DateTime.Now);
                    cmd.Parameters.AddWithValue("@Status", "Pending");
                    cmd.Parameters.AddWithValue("@Priority", "Medium");

                    cmd.ExecuteNonQuery();
                }
            }
        }

        public bool DeleteMessage(int messageId, int adminUserId, string reason)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlTransaction transaction = conn.BeginTransaction())
                {
                    try
                    {
                        using (SqlCommand cmd = new SqlCommand(
                            "UPDATE CommunityChat SET IsDeleted = 1, DeletedBy = @AdminID, DeletedDate = @DeletedDate, DeleteReason = @Reason WHERE CommunityChatID = @MessageID",
                            conn, transaction))
                        {
                            cmd.Parameters.AddWithValue("@MessageID", messageId);
                            cmd.Parameters.AddWithValue("@AdminID", adminUserId);
                            cmd.Parameters.AddWithValue("@DeletedDate", DateTime.Now);
                            cmd.Parameters.AddWithValue("@Reason", reason);

                            int result = cmd.ExecuteNonQuery();

                            using (SqlCommand logCmd = new SqlCommand(
                                "INSERT INTO AdminAction (AdminUserID, ActionType, ActionDescription) VALUES (@AdminID, @ActionType, @Description)",
                                conn, transaction))
                            {
                                logCmd.Parameters.AddWithValue("@AdminID", adminUserId);
                                logCmd.Parameters.AddWithValue("@ActionType", "Message Deleted");
                                logCmd.Parameters.AddWithValue("@Description", $"Deleted message ID {messageId}. Reason: {reason}");
                                logCmd.ExecuteNonQuery();
                            }

                            transaction.Commit();
                            return result > 0;
                        }
                    }
                    catch
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }
    }
}
