using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class DownloadService : BaseService
    {
        public int InsertDownload(int userId, string trimester, string fileName, string filePath)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();

                using (SqlCommand cmd = new SqlCommand("sp_InsertUserDownload", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;

                    cmd.Parameters.AddWithValue("@UserID", userId);
                    cmd.Parameters.AddWithValue("@Trimester", trimester);
                    cmd.Parameters.AddWithValue("@FileName", fileName);
                    cmd.Parameters.AddWithValue("@FilePath", filePath);

                    return cmd.ExecuteNonQuery();
                }
            }
        }


        public List<UserDownload> GetDownloadsByUser(int userId)
        {
            List<UserDownload> result = new List<UserDownload>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                using (SqlCommand cmd = new SqlCommand("sp_GetDownloadsByUser", conn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            result.Add(new UserDownload
                            {
                                DownloadID = reader["DownloadID"] != DBNull.Value ? Convert.ToInt32(reader["DownloadID"]) : 0,
                                UserID = reader["UserID"] != DBNull.Value ? Convert.ToInt32(reader["UserID"]) : 0,
                                Trimester = reader["Trimester"] != DBNull.Value ? reader["Trimester"].ToString() : null,
                                FileName = reader["FileName"] != DBNull.Value ? reader["FileName"].ToString() : null,
                                FilePath = reader["FilePath"] != DBNull.Value ? reader["FilePath"].ToString() : null,
                                DownloadDate = reader["DownloadDate"] != DBNull.Value ? Convert.ToDateTime(reader["DownloadDate"]) : DateTime.MinValue
                            });
                        }
                    }
                }
            }

            return result;
        }

    
}
}
