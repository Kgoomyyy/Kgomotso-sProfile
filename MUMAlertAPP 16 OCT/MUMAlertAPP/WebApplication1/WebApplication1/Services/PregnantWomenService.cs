using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class PregnantWomenService : BaseService
    {
        public bool SaveProfile(PregnantWomen profile)
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();

                    SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM PregnantWomen WHERE UserID = @UserID", conn);
                    checkCmd.Parameters.AddWithValue("@UserID", profile.UserID);

                    int count = Convert.ToInt32(checkCmd.ExecuteScalar());

                    string query = count > 0

                     ? "UPDATE PregnantWomen SET Stage = @Stage, MedicalHistory = @MedicalHistory, Weeks = @Weeks, StartDate = @StartDate WHERE UserID = @UserID"
                     : "INSERT INTO PregnantWomen (UserID, Stage, MedicalHistory, Weeks, StartDate) VALUES (@UserID, @Stage, @MedicalHistory, @Weeks, @StartDate)";

                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", profile.UserID);
                    cmd.Parameters.AddWithValue("@Stage", (object)profile.Stage ?? DBNull.Value);
                    cmd.Parameters.AddWithValue("@MedicalHistory", string.IsNullOrEmpty(profile.MedicalHistory) ? DBNull.Value : (object)profile.MedicalHistory);
                    cmd.Parameters.AddWithValue("@Weeks", profile.Weeks);
                    cmd.Parameters.AddWithValue("@StartDate", profile.StartDate.HasValue ? (object)profile.StartDate.Value.Date : DBNull.Value);
                    int rows = cmd.ExecuteNonQuery();
                    return rows > 0;
                }
            }
            catch (Exception ex)
            {
                // Log error
                System.Diagnostics.Debug.WriteLine("SaveProfile Error: " + ex.ToString());

                // Optionally throw or handle it to see errors in your UI:
                throw new Exception("Database operation failed: " + ex.Message, ex);
            }
        }
        public int GetPregnantWomanIdByUserId(int userId)
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();
                    string query = "SELECT PregnantWomanID FROM PregnantWomen WHERE UserID = @UserID";
                    SqlCommand cmd = new SqlCommand(query, conn);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                        return Convert.ToInt32(result);

                    return 0; // 0 means no profile found
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("GetPregnantWomanIdByUserId Error: " + ex.ToString());
                throw new Exception("Could not fetch PregnantWomanID: " + ex.Message, ex);
            }
        }

        public int GetTotalPregnantWomen()
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();
                    string query = "SELECT COUNT(*) FROM PregnantWomen";
                    SqlCommand cmd = new SqlCommand(query, conn);

                    return Convert.ToInt32(cmd.ExecuteScalar());
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("GetTotalPregnantWomen Error: " + ex.ToString());
                throw;
            }
        }

        public PregnantWomen GetProfileByUserId(int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = @"
                    SELECT TOP 1 PregnantWomanID, UserID
                    FROM PregnantWomen
                    WHERE UserID = @UserID";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    using (var reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new PregnantWomen
                            {
                                PregnantWomanID = Convert.ToInt32(reader["PregnantWomanID"]),
                                
                                UserID = Convert.ToInt32(reader["UserID"])
                            };
                        }
                    }
                }
            }
            return null; // No profile found
        }


    }
}