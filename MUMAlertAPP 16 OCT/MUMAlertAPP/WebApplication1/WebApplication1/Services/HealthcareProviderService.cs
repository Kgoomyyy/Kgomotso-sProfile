using System;
using System.Data.SqlClient;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class HealthcareProviderService : BaseService
    {
        public bool AddHealthcareProvider(HealthcareProvider provider)
        {
            using (SqlConnection conn = GetConnection())
            {
                string query = @"
                    INSERT INTO HealthcareProviders (Name, Phone, Email, IsActive, CreatedDate)
                    VALUES (@Name, @Phone, @Email, @IsActive, @CreatedDate)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Name", provider.Name);
                    cmd.Parameters.AddWithValue("@Phone", provider.Phone);
                    cmd.Parameters.AddWithValue("@Email", provider.Email);
                    cmd.Parameters.AddWithValue("@IsActive", provider.IsActive);
                    cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                    conn.Open();
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }
    }
}
