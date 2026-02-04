using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class AdoptionServiceService : BaseService
    {
        public List<AdoptionService> GetCenters(string city = "", string search = "")
        {
            var centers = new List<AdoptionService>();

            try
            {
                using (var conn = GetConnection())
                {
                    conn.Open();

                    string sql = "SELECT CenterID, CenterName, Address, City, Latitude, Longitude, Phone, Email, Services, OperatingHours, Status FROM AdoptionServices WHERE 1=1";

                    if (!string.IsNullOrEmpty(city))
                    {
                        sql += " AND City = @City";
                    }

                    if (!string.IsNullOrEmpty(search))
                    {
                        // Only match first letter of CenterName
                        sql += " AND CenterName LIKE @Search + '%'";
                    }

                    sql += " ORDER BY CenterName";

                    using (var cmd = new SqlCommand(sql, conn))
                    {
                        if (!string.IsNullOrEmpty(city))
                        {
                            cmd.Parameters.AddWithValue("@City", city);
                        }

                        if (!string.IsNullOrEmpty(search))
                        {
                            // Take only first letter
                            string firstLetter = search.Substring(0, 1);
                            cmd.Parameters.AddWithValue("@Search", firstLetter);
                        }

                        using (var reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                centers.Add(new AdoptionService
                                {
                                    CenterID = (int)reader["CenterID"],
                                    CenterName = reader["CenterName"]?.ToString() ?? "",
                                    Address = reader["Address"]?.ToString() ?? "",
                                    City = reader["City"]?.ToString() ?? "",
                                    Latitude = reader["Latitude"] != DBNull.Value ? Convert.ToDouble(reader["Latitude"]) : 0.0,
                                    Longitude = reader["Longitude"] != DBNull.Value ? Convert.ToDouble(reader["Longitude"]) : 0.0,
                                    Phone = 0 + reader["Phone"]?.ToString() ?? "",
                                    Email = reader["Email"]?.ToString() ?? "",
                                    Services = reader["Services"]?.ToString() ?? "",
                                    OperatingHours = reader["OperatingHours"]?.ToString() ?? "",
                                    Status = reader["Status"]?.ToString() ?? "Unknown"
                                });
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in GetCenters: " + ex.ToString());
                throw;
            }

            return centers;
        }


        // Alternative method for more advanced searching
        public List<AdoptionService> SearchCenters(string searchTerm = "", string city = "", string status = "")
        {
            var centers = new List<AdoptionService>();

            try
            {
                using (var conn = GetConnection())
                {
                    conn.Open();

                    var sql = @"
                        SELECT CenterID, CenterName, Address, City, Latitude, Longitude, 
                               Phone, Email, Services, OperatingHours, Status 
                        FROM AdoptionServices 
                        WHERE 1=1";

                    var parameters = new List<SqlParameter>();

                    if (!string.IsNullOrEmpty(searchTerm))
                    {
                        sql += @" AND (
                            CenterName LIKE @SearchTerm OR 
                            Address LIKE @SearchTerm OR 
                            City LIKE @SearchTerm OR 
                            Services LIKE @SearchTerm OR
                            Email LIKE @SearchTerm
                        )";
                        parameters.Add(new SqlParameter("@SearchTerm", "%" + searchTerm + "%"));
                    }

                    if (!string.IsNullOrEmpty(city))
                    {
                        sql += " AND City = @City";
                        parameters.Add(new SqlParameter("@City", city));
                    }

                    if (!string.IsNullOrEmpty(status))
                    {
                        sql += " AND Status = @Status";
                        parameters.Add(new SqlParameter("@Status", status));
                    }

                    sql += " ORDER BY CenterName";

                    using (var cmd = new SqlCommand(sql, conn))
                    {
                        cmd.Parameters.AddRange(parameters.ToArray());

                        using (var reader = cmd.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                centers.Add(new AdoptionService
                                {
                                    CenterID = (int)reader["CenterID"],
                                    CenterName = reader["CenterName"]?.ToString() ?? "",
                                    Address = reader["Address"]?.ToString() ?? "",
                                    City = reader["City"]?.ToString() ?? "",
                                    Latitude = reader["Latitude"] != DBNull.Value ? Convert.ToDouble(reader["Latitude"]) : 0.0,
                                    Longitude = reader["Longitude"] != DBNull.Value ? Convert.ToDouble(reader["Longitude"]) : 0.0,
                                    Phone = reader["Phone"]?.ToString() ?? "",
                                    Email = reader["Email"]?.ToString() ?? "",
                                    Services = reader["Services"]?.ToString() ?? "",
                                    OperatingHours = reader["OperatingHours"]?.ToString() ?? "",
                                    Status = reader["Status"]?.ToString() ?? "Unknown"
                                });
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error in SearchCenters: " + ex.ToString());
                throw;
            }

            return centers;
        }
    }
}