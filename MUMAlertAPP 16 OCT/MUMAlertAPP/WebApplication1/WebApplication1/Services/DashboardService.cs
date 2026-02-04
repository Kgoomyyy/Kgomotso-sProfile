using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class DashboardService : BaseService
    {
        public DashboardService() : base()
        {
            if (string.IsNullOrEmpty(connStr))
            {
                throw new InvalidOperationException("Connection string 'MumAlertDB' not found in web.config");
            }
        }

        public int GetActiveUsersCount()
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();
                    string query = @"
                        SELECT COUNT(*) 
                        FROM [MumAlert].[dbo].[User] 
                        WHERE IsActive = 1 OR IsActive IS NULL";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        object result = cmd.ExecuteScalar();
                        return Convert.ToInt32(result ?? 0);
                    }
                }
            }
            catch (SqlException ex) when (ex.Message.Contains("Invalid column name 'IsActive'"))
            {
                return GetTotalUsersCount();
            }
            catch
            {
                return 0;
            }
        }

        public int GetTotalUsersCount()
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();
                    string query = "SELECT COUNT(*) FROM [MumAlert].[dbo].[User]";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        object result = cmd.ExecuteScalar();
                        return Convert.ToInt32(result ?? 0);
                    }
                }
            }
            catch
            {
                return 0;
            }
        }

        public int GetAppointmentsCount()
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();
                    string[] possibleTableNames = { "Appointments", "Appointment", "BookedAppointments", "UserAppointments" };

                    foreach (string tableName in possibleTableNames)
                    {
                        try
                        {
                            string query = $@"
                                SELECT COUNT(*) 
                                FROM [MumAlert].[dbo].[{tableName}] 
                                WHERE AppointmentDate >= CAST(GETDATE() AS DATE)";

                            using (SqlCommand cmd = new SqlCommand(query, conn))
                            {
                                object result = cmd.ExecuteScalar();
                                return Convert.ToInt32(result ?? 0);
                            }
                        }
                        catch (SqlException)
                        {
                            continue;
                        }
                    }

                    return 0;
                }
            }
            catch
            {
                return 0;
            }
        }

        public int GetEmergencyAlertsCount()
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();
                    string[] possibleTableNames = { "EmergencyAlerts", "Alerts", "EmergencyNotifications", "UserAlerts" };

                    foreach (string tableName in possibleTableNames)
                    {
                        try
                        {
                            string query = $@"
                                SELECT COUNT(*) 
                                FROM [MumAlert].[dbo].[{tableName}] 
                                WHERE CreatedDate >= DATEADD(day, -7, GETDATE())
                                AND (Status = 'Active' OR Status IS NULL)";

                            using (SqlCommand cmd = new SqlCommand(query, conn))
                            {
                                object result = cmd.ExecuteScalar();
                                return Convert.ToInt32(result ?? 0);
                            }
                        }
                        catch (SqlException)
                        {
                            continue;
                        }
                    }

                    return 0;
                }
            }
            catch
            {
                return 0;
            }
        }

        public DashboardStatistics GetDashboardStatistics()
        {
            return new DashboardStatistics
            {
                ActiveUsersCount = GetActiveUsersCount(),
                AppointmentsCount = GetAppointmentsCount(),
                EmergencyAlertsCount = GetEmergencyAlertsCount()
            };
        }
    }
}