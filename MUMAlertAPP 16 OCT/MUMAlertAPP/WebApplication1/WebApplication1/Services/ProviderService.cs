using System;
using System.Data.SqlClient;

namespace WebApplication1.Services
{
    public class ProviderService : BaseService
    {
        public void SetProviderAmbulanceResponse(int emergencyId, int providerId, bool available)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                var cmd = new SqlCommand("UPDATE EmergencyEvents SET AssignedProviderID=@pid, AssignedAmbulanceAvailable=@avail, Status = CASE WHEN @avail=1 THEN 'AmbulanceEnRoute' ELSE 'Pending' END WHERE EmergencyID=@eid", conn);
                cmd.Parameters.AddWithValue("@pid", providerId);
                cmd.Parameters.AddWithValue("@avail", available ? 1 : 0);
                cmd.Parameters.AddWithValue("@eid", emergencyId);
                cmd.ExecuteNonQuery();
            }
        }
    }
}
