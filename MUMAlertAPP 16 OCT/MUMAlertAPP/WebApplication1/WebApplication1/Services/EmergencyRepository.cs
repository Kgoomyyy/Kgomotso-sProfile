using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class EmergencyRepository : BaseService
    {


        // Trigger emergency with patient location
        public int TriggerEmergency(int pregnantWomanId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = @"
            INSERT INTO EmergencyEvents (PregnantWomanID, TriggeredAt, Status)
            OUTPUT INSERTED.EmergencyID
            VALUES (@PregnantWomanID, GETDATE(), 'Pending')";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@PregnantWomanID", pregnantWomanId);

                object result = cmd.ExecuteScalar();
                return result != null ? Convert.ToInt32(result) : 0;
            }
        }


        public EmergencyEvent GetEmergencyStatus(int emergencyId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT Status, Notes, AmbulanceLatitude, AmbulanceLongitude,
                           PatientLatitude, PatientLongitude, AssignedProviderID,
                           TriggeredAt, AcceptedAt, DispatchedAt, ArrivedAtPatientAt, ArrivedAtHospitalAt
                    FROM EmergencyEvents WHERE EmergencyID = @EmergencyID", conn);
                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new EmergencyEvent
                    {
                        Status = reader["Status"].ToString(),
                        Notes = reader["Notes"].ToString(),
                        AmbulanceLatitude = reader["AmbulanceLatitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["AmbulanceLatitude"]),
                        AmbulanceLongitude = reader["AmbulanceLongitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["AmbulanceLongitude"]),
                        PatientLatitude = reader["PatientLatitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["PatientLatitude"]),
                        PatientLongitude = reader["PatientLongitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["PatientLongitude"]),
                        AssignedProviderID = reader["AssignedProviderID"] == DBNull.Value ? (int?)null : Convert.ToInt32(reader["AssignedProviderID"]),
                        TriggeredAt = Convert.ToDateTime(reader["TriggeredAt"]),
                        AcceptedAt = reader["AcceptedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["AcceptedAt"]),
                        DispatchedAt = reader["DispatchedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["DispatchedAt"]),
                        ArrivedAtPatientAt = reader["ArrivedAtPatientAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["ArrivedAtPatientAt"]),
                        ArrivedAtHospitalAt = reader["ArrivedAtHospitalAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["ArrivedAtHospitalAt"])
                    };
                }
            }
            return null;
        }

        public void UpdateEmergencyStatus(int emergencyId, string status, int providerId, string notes)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET Status = @Status, AssignedProviderID = @ProviderID, Notes = @Notes
                    WHERE EmergencyID = @EmergencyID", conn);
                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@ProviderID", providerId);
                cmd.Parameters.AddWithValue("@Notes", (object)notes ?? DBNull.Value);
                cmd.ExecuteNonQuery();
            }
        }

        // UPDATE AMBULANCE LOCATION
        public void UpdateAmbulanceLocation(int emergencyId, double latitude, double longitude)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET AmbulanceLatitude = @Lat, AmbulanceLongitude = @Lng
                    WHERE EmergencyID = @EmergencyID", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@Lat", latitude);
                cmd.Parameters.AddWithValue("@Lng", longitude);
                cmd.ExecuteNonQuery();
            }
        }

        // UPDATE PATIENT LOCATION (LIVE TRACKING)
        public void UpdatePatientLocation(int emergencyId, double latitude, double longitude)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET PatientLatitude = @Lat, PatientLongitude = @Lng
                    WHERE EmergencyID = @EmergencyID", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@Lat", latitude);
                cmd.Parameters.AddWithValue("@Lng", longitude);
                cmd.ExecuteNonQuery();
            }
        }

        public void AcceptEmergency(int emergencyId, int providerId)
        {
            using (var conn = GetConnection())
            {
                conn.Open();
                var cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET Status = 'Accepted', 
                        AssignedProviderID = @ProviderID, 
                        Notes = 'Emergency accepted by healthcare provider', 
                        AcceptedAt = GETDATE(),
                        AssignedAmbulanceAvailable = 1
                    WHERE EmergencyID = @EmergencyID AND Status = 'Pending'", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@ProviderID", providerId);
                cmd.ExecuteNonQuery();
            }
        }

        public List<EmergencyEvent> GetAllEmergencies()
        {
            List<EmergencyEvent> emergencies = new List<EmergencyEvent>();
            using (var conn = GetConnection())
            {
                conn.Open();
                var cmd = new SqlCommand(@"
                    SELECT EmergencyID, PregnantWomanID, Status, Notes, AssignedProviderID, 
                           AcceptedAt, DispatchedAt, ArrivedAtPatientAt, ArrivedAtHospitalAt,
                           AmbulanceLatitude, AmbulanceLongitude,
                           PatientLatitude, PatientLongitude
                    FROM EmergencyEvents
                    WHERE Status != 'ArrivedAtHospital'
                    ORDER BY TriggeredAt DESC", conn);

                var reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    emergencies.Add(new EmergencyEvent
                    {
                        EmergencyID = Convert.ToInt32(reader["EmergencyID"]),
                        PregnantWomanID = Convert.ToInt32(reader["PregnantWomanID"]),
                        Status = reader["Status"].ToString(),
                        Notes = reader["Notes"].ToString(),
                        AssignedProviderID = reader["AssignedProviderID"] == DBNull.Value ? (int?)null : Convert.ToInt32(reader["AssignedProviderID"]),
                        AcceptedAt = reader["AcceptedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["AcceptedAt"]),
                        DispatchedAt = reader["DispatchedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["DispatchedAt"]),
                        ArrivedAtPatientAt = reader["ArrivedAtPatientAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["ArrivedAtPatientAt"]),
                        ArrivedAtHospitalAt = reader["ArrivedAtHospitalAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["ArrivedAtHospitalAt"]),
                        AmbulanceLatitude = reader["AmbulanceLatitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["AmbulanceLatitude"]),
                        AmbulanceLongitude = reader["AmbulanceLongitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["AmbulanceLongitude"]),
                        PatientLatitude = reader["PatientLatitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["PatientLatitude"]),
                        PatientLongitude = reader["PatientLongitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["PatientLongitude"])
                    });
                }
            }
            return emergencies;
        }

        public void DispatchEmergency(int emergencyId)
        {
            using (var conn = GetConnection())
            {
                conn.Open();

                double hospitalLat = -32.984918928346694;
                double hospitalLng = 27.92713494158101;

                var cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET Status = 'Dispatched', 
                        Notes = 'Ambulance dispatched from hospital and en route to patient location', 
                        DispatchedAt = GETDATE(),
                        AmbulanceLatitude = @HospitalLat,
                        AmbulanceLongitude = @HospitalLng
                    WHERE EmergencyID = @EmergencyID AND Status = 'Accepted'", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@HospitalLat", hospitalLat);
                cmd.Parameters.AddWithValue("@HospitalLng", hospitalLng);
                cmd.ExecuteNonQuery();
            }
        }

        public void ArriveAtPatient(int emergencyId)
        {
            using (var conn = GetConnection())
            {
                conn.Open();

                // Update ambulance location to patient location
                var cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET Status = 'ArrivedAtPatient', 
                        Notes = 'Ambulance crew has arrived at patient location and providing care', 
                        ArrivedAtPatientAt = GETDATE(),
                        AmbulanceLatitude = PatientLatitude,
                        AmbulanceLongitude = PatientLongitude
                    WHERE EmergencyID = @EmergencyID AND Status = 'Dispatched'", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.ExecuteNonQuery();
            }
        }

        public void ArriveAtHospital(int emergencyId)
        {
            using (var conn = GetConnection())
            {
                conn.Open();

                double hospitalLat = -32.984918928346694;
                double hospitalLng = 27.92713494158101;

                var cmd = new SqlCommand(@"
                    UPDATE EmergencyEvents
                    SET Status = 'ArrivedAtHospital', 
                        Notes = 'Patient safely delivered to hospital - Emergency completed', 
                        ArrivedAtHospitalAt = GETDATE(),
                        AmbulanceLatitude = @HospitalLat,
                        AmbulanceLongitude = @HospitalLng
                    WHERE EmergencyID = @EmergencyID AND Status = 'ArrivedAtPatient'", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@HospitalLat", hospitalLat);
                cmd.Parameters.AddWithValue("@HospitalLng", hospitalLng);
                cmd.ExecuteNonQuery();
            }
        }

        /// <summary>
        /// Get active emergency ID for a user (not yet arrived at hospital)
        /// </summary>


        /// <summary>
        /// Check if user can trigger new emergency (no active emergency exists)
        /// </summary>
        public bool CanTriggerEmergency(int userId)
        {
            return !GetActiveEmergencyId(userId).HasValue;
        }

        /// <summary>
        /// Get emergency with provider details (name, surname)
        /// </summary>
        public EmergencyEventWithProvider GetEmergencyWithProvider(int emergencyId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"
                    SELECT 
                        e.EmergencyID, e.PregnantWomanID, e.Status, e.Notes,
                        e.TriggeredAt, e.AcceptedAt, e.DispatchedAt, e.ArrivedAtPatientAt, e.ArrivedAtHospitalAt,
                        e.AmbulanceLatitude, e.AmbulanceLongitude, e.PatientLatitude, e.PatientLongitude,
                        e.AssignedProviderID,
                        u.FirstName AS ProviderFirstName, 
                        u.LastName AS ProviderLastName,
                        u.CellphoneNumber AS ProviderPhone,
                        u.EmailAddress AS ProviderEmail
                    FROM EmergencyEvents e
                    LEFT JOIN [User] u ON e.AssignedProviderID = u.UserID
                    WHERE e.EmergencyID = @EmergencyID", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new EmergencyEventWithProvider
                    {
                        EmergencyID = Convert.ToInt32(reader["EmergencyID"]),
                        PregnantWomanID = Convert.ToInt32(reader["PregnantWomanID"]),
                        Status = reader["Status"].ToString(),
                        Notes = reader["Notes"].ToString(),
                        TriggeredAt = Convert.ToDateTime(reader["TriggeredAt"]),
                        AcceptedAt = reader["AcceptedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["AcceptedAt"]),
                        DispatchedAt = reader["DispatchedAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["DispatchedAt"]),
                        ArrivedAtPatientAt = reader["ArrivedAtPatientAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["ArrivedAtPatientAt"]),
                        ArrivedAtHospitalAt = reader["ArrivedAtHospitalAt"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(reader["ArrivedAtHospitalAt"]),
                        AmbulanceLatitude = reader["AmbulanceLatitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["AmbulanceLatitude"]),
                        AmbulanceLongitude = reader["AmbulanceLongitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["AmbulanceLongitude"]),
                        PatientLatitude = reader["PatientLatitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["PatientLatitude"]),
                        PatientLongitude = reader["PatientLongitude"] == DBNull.Value ? (double?)null : Convert.ToDouble(reader["PatientLongitude"]),
                        AssignedProviderID = reader["AssignedProviderID"] == DBNull.Value ? (int?)null : Convert.ToInt32(reader["AssignedProviderID"]),
                        ProviderFirstName = reader["ProviderFirstName"] == DBNull.Value ? null : reader["ProviderFirstName"].ToString(),
                        ProviderLastName = reader["ProviderLastName"] == DBNull.Value ? null : reader["ProviderLastName"].ToString(),
                        ProviderPhone = reader["ProviderPhone"] == DBNull.Value ? null : reader["ProviderPhone"].ToString(),
                        ProviderEmail = reader["ProviderEmail"] == DBNull.Value ? null : reader["ProviderEmail"].ToString()
                    };
                }
            }
            return null;
        }

        private EmergencyEvent MapEmergency(SqlDataReader reader)
        {
            if (!reader.HasRows) return null;
            reader.Read();

            return new EmergencyEvent
            {
                EmergencyID = reader.GetInt32(reader.GetOrdinal("EmergencyID")),
                Status = reader.GetString(reader.GetOrdinal("Status")),
                // Use GetDecimal/GetDouble as needed based on SQL type
                PatientLatitude = reader.IsDBNull(reader.GetOrdinal("PatientLatitude")) ? (double?)null : reader.GetDouble(reader.GetOrdinal("PatientLatitude")),
                PatientLongitude = reader.IsDBNull(reader.GetOrdinal("PatientLongitude")) ? (double?)null : reader.GetDouble(reader.GetOrdinal("PatientLongitude")),
                AmbulanceLatitude = reader.IsDBNull(reader.GetOrdinal("AmbulanceLatitude")) ? (double?)null : reader.GetDouble(reader.GetOrdinal("AmbulanceLatitude")),
                AmbulanceLongitude = reader.IsDBNull(reader.GetOrdinal("AmbulanceLongitude")) ? (double?)null : reader.GetDouble(reader.GetOrdinal("AmbulanceLongitude")),
                Notes = reader.IsDBNull(reader.GetOrdinal("Notes")) ? "Ambulance on its way." : reader.GetString(reader.GetOrdinal("Notes")),
                AssignedProviderID = reader.IsDBNull(reader.GetOrdinal("AssignedProviderID")) ? (int?)null : reader.GetInt32(reader.GetOrdinal("AssignedProviderID")),

                // Mapping Timestamps
                TriggeredAt = (DateTime)(reader.IsDBNull(reader.GetOrdinal("TriggeredAt")) ? (DateTime?)null : reader.GetDateTime(reader.GetOrdinal("TriggeredAt"))),
                AcceptedAt = reader.IsDBNull(reader.GetOrdinal("AcceptedAt")) ? (DateTime?)null : reader.GetDateTime(reader.GetOrdinal("AcceptedAt")),
                DispatchedAt = reader.IsDBNull(reader.GetOrdinal("DispatchedAt")) ? (DateTime?)null : reader.GetDateTime(reader.GetOrdinal("DispatchedAt")),
                ArrivedAtPatientAt = reader.IsDBNull(reader.GetOrdinal("ArrivedAtPatientAt")) ? (DateTime?)null : reader.GetDateTime(reader.GetOrdinal("ArrivedAtPatientAt")),
                ArrivedAtHospitalAt = reader.IsDBNull(reader.GetOrdinal("ArrivedAtHospitalAt")) ? (DateTime?)null : reader.GetDateTime(reader.GetOrdinal("ArrivedAtHospitalAt"))
            };
        }

        public EmergencyEvent GetActiveEmergencyForUser(int pregnantWomanId)
        {
            string query = @"
        SELECT TOP 1 *
        FROM EmergencyEvents
        WHERE PregnantWomanID = @PregnantWomanID
          AND Status <> 'ArrivedAtHospital'
        ORDER BY EmergencyID DESC";

            using (SqlConnection conn = GetConnection())
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@PregnantWomanID", pregnantWomanId);

                conn.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    return MapEmergency(reader);
                }
            }
        }


        public int? GetActiveEmergencyId(int pregnantWomanId)
        {
            int? emergencyId = null;

            using (SqlConnection conn = GetConnection())
            {
                string query = @"
                    SELECT TOP 1 EmergencyID
                    FROM EmergencyEvents
                    WHERE PregnantWomanID = @PregnantWomanID
                      AND Status IN ('Pending', 'Accepted')
                    ORDER BY TriggeredAt DESC";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@PregnantWomanID", pregnantWomanId);
                    conn.Open();

                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                        emergencyId = Convert.ToInt32(result);
                }
            }

            return emergencyId;
        }

        public EmergencyEvent GetEmergencyById(int emergencyId)
        {
            // Used by the static WebMethod for polling updates
            string query = @"
                SELECT * FROM EmergencyEvents 
                WHERE EmergencyID = @EmergencyID";

            using (SqlConnection conn = GetConnection())
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                conn.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    return MapEmergency(reader);
                }
            }
        }

        public void UpdatePatientCoordinates(int emergencyId, double latitude, double longitude)
        {
            string query = @"
            UPDATE EmergencyEvents 
            SET PatientLatitude = @Lat, 
                PatientLongitude = @Lng 
            WHERE EmergencyID = @EmergencyID AND Status <> 'ArrivedAtHospital'";

            using (SqlConnection conn = GetConnection())
            using (var cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@Lat", latitude);
                cmd.Parameters.AddWithValue("@Lng", longitude);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        public int GetTodayEmergencyAlertsCount()
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = @"
            SELECT COUNT(*) 
            FROM EmergencyEvents 
            WHERE CAST(TriggeredAt AS DATE) = CAST(GETDATE() AS DATE)";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    return (int)cmd.ExecuteScalar();
                }
            }
        }

        // ADD THIS METHOD TO YOUR EmergencyRepository.cs CLASS

        /// <summary>
        /// Initialize ambulance location at hospital when accepting emergency
        /// </summary>
        public void AcceptEmergencyWithHospitalLocation(int emergencyId, int providerId)
        {
            using (var conn = GetConnection())
            {
                conn.Open();

                // Hospital coordinates
                double hospitalLat = -32.98478989539888;
                double hospitalLng = 27.934457582696425;

                var cmd = new SqlCommand(@"
            UPDATE EmergencyEvents
            SET Status = 'Accepted', 
                AssignedProviderID = @ProviderID, 
                Notes = 'Emergency accepted by healthcare provider', 
                AcceptedAt = GETDATE(),
                AssignedAmbulanceAvailable = 1,
                AmbulanceLatitude = @HospitalLat,
                AmbulanceLongitude = @HospitalLng
            WHERE EmergencyID = @EmergencyID AND Status = 'Pending'", conn);

                cmd.Parameters.AddWithValue("@EmergencyID", emergencyId);
                cmd.Parameters.AddWithValue("@ProviderID", providerId);
                cmd.Parameters.AddWithValue("@HospitalLat", hospitalLat);
                cmd.Parameters.AddWithValue("@HospitalLng", hospitalLng);
                cmd.ExecuteNonQuery();
            }
        }
    }
}