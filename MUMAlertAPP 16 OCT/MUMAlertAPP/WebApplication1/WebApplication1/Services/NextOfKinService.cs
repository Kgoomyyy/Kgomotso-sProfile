using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class NextOfKinService : BaseService
    {
        public bool SaveNextOfKin(NextOfKin kin)
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    conn.Open();


                    SqlCommand cmd = new SqlCommand(@"
    INSERT INTO NextOfKin (UserID, FirstName, LastName, Relationship, PhoneNumber, Address, IsPrimary, Email)
    VALUES (@UserID, @FirstName, @LastName, @Relationship, @PhoneNumber, @Address, @IsPrimary, @Email)", conn);

                    cmd.Parameters.AddWithValue("@Email", string.IsNullOrEmpty(kin.Email) ? (object)DBNull.Value : kin.Email);
                    cmd.Parameters.AddWithValue("@UserID", kin.UserID);
                    cmd.Parameters.AddWithValue("@FirstName", kin.FirstName);
                    cmd.Parameters.AddWithValue("@LastName", kin.LastName);
                    cmd.Parameters.AddWithValue("@Relationship", kin.Relationship);
                    cmd.Parameters.AddWithValue("@PhoneNumber", kin.PhoneNumber);
                    cmd.Parameters.AddWithValue("@Address", string.IsNullOrEmpty(kin.Address) ? (object)DBNull.Value : kin.Address);
                    cmd.Parameters.AddWithValue("@IsPrimary", kin.IsPrimary);

                    return cmd.ExecuteNonQuery() > 0;
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Error saving Next of Kin: " + ex.Message, ex);
            }
        }

        public List<NextOfKin> GetNextOfKinByUser(int userId)
        {
            List<NextOfKin> list = new List<NextOfKin>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT * FROM NextOfKin WHERE UserID = @UserID", conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    list.Add(new NextOfKin
                    {
                        NextOfKinID = Convert.ToInt32(reader["NextOfKinID"]),
                        UserID = Convert.ToInt32(reader["UserID"]),
                        FirstName = reader["FirstName"].ToString(),
                        LastName = reader["LastName"].ToString(),
                        Relationship = reader["Relationship"].ToString(),
                        PhoneNumber = reader["PhoneNumber"].ToString(),
                        Address = reader["Address"]?.ToString(),
                        IsPrimary = Convert.ToBoolean(reader["IsPrimary"])
                    });
                }
            }

            return list;
        }
    }
}