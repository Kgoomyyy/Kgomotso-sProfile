using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Services
{
    public class PregnancyService : BaseService
    {

        public int? GetWeeksByUserId(int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT Weeks, StartDate FROM PregnantWomen WHERE UserID = @UserID", conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        int initialWeeks = reader["Weeks"] != DBNull.Value ? Convert.ToInt32(reader["Weeks"]) : 0;
                        DateTime? startDate = reader["StartDate"] != DBNull.Value ? (DateTime?)Convert.ToDateTime(reader["StartDate"]) : null;

                        // If no StartDate, just return stored Weeks (best-effort)
                        if (!startDate.HasValue)
                        {
                            return Math.Min(40, Math.Max(0, initialWeeks));
                        }

                        // compute elapsed weeks by elapsed days / 7
                        int daysElapsed = (DateTime.Today - startDate.Value.Date).Days;
                        int elapsedWeeks = daysElapsed >= 0 ? (daysElapsed / 7) : 0;

                        int currentWeek = initialWeeks + elapsedWeeks;

                        // clamp to sensible range 0..40
                        if (currentWeek < 0) currentWeek = 0;
                        if (currentWeek > 40) currentWeek = 40;

                        return currentWeek;
                    }
                }
            }

            return null;
        }



    }
}