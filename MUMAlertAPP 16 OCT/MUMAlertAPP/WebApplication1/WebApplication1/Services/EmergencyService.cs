using System;
using System.Web;
using System.Web.Services;
using System.Web.Script.Services;
using System.Web.Script.Serialization;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1.Services
{
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    [ScriptService]
    public class EmergencyService : WebService
    {
        private readonly EmergencyRepository repo = new EmergencyRepository();
        private readonly UserService userService = new UserService();

        [WebMethod]
        public int TriggerEmergency(int userId)
        {
            return repo.TriggerEmergency(userId);
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string GetEmergencyStatus(int emergencyId)
        {
            try
            {
                var data = repo.GetEmergencyStatus(emergencyId);
                return new JavaScriptSerializer().Serialize(data);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in GetEmergencyStatus: {ex.Message}");
                throw;
            }
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool UpdateEmergencyStatus(int emergencyId, string status, int providerId, string notes)
        {
            try
            {
                repo.UpdateEmergencyStatus(emergencyId, status, providerId, notes);
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in UpdateEmergencyStatus: {ex.Message}");
                return false;
            }
        }

        /// <summary>
        /// Update ambulance location for an emergency
        /// </summary>
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool UpdateAmbulanceLocation(int emergencyId, double latitude, double longitude)
        {
            try
            {
                // Validate coordinates
                if (latitude < -90 || latitude > 90)
                {
                    throw new ArgumentException("Latitude must be between -90 and 90");
                }

                if (longitude < -180 || longitude > 180)
                {
                    throw new ArgumentException("Longitude must be between -180 and 180");
                }

                // Log the update attempt
                System.Diagnostics.Debug.WriteLine($"Updating ambulance location - EmergencyID: {emergencyId}, Lat: {latitude}, Lng: {longitude}");

                // Call repository method
                repo.UpdateAmbulanceLocation(emergencyId, latitude, longitude);

                System.Diagnostics.Debug.WriteLine("Ambulance location updated successfully");
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in UpdateAmbulanceLocation: {ex.Message}");
                System.Diagnostics.Debug.WriteLine($"Stack trace: {ex.StackTrace}");
                throw new Exception($"Failed to update ambulance location: {ex.Message}");
            }
        }

        /// <summary>
        /// Update patient location for an emergency
        /// </summary>
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public bool UpdatePatientLocation(int emergencyId, double latitude, double longitude)
        {
            try
            {
                // Validate coordinates
                if (latitude < -90 || latitude > 90)
                {
                    throw new ArgumentException("Latitude must be between -90 and 90");
                }

                if (longitude < -180 || longitude > 180)
                {
                    throw new ArgumentException("Longitude must be between -180 and 180");
                }

                System.Diagnostics.Debug.WriteLine($"Updating patient location - EmergencyID: {emergencyId}, Lat: {latitude}, Lng: {longitude}");

                repo.UpdatePatientLocation(emergencyId, latitude, longitude);

                System.Diagnostics.Debug.WriteLine("Patient location updated successfully");
                return true;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in UpdatePatientLocation: {ex.Message}");
                throw new Exception($"Failed to update patient location: {ex.Message}");
            }
        }

        /// <summary>
        /// Get active emergency ID for a user (not yet arrived at hospital)
        /// </summary>
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public int? GetActiveEmergencyId(int userId)
        {
            try
            {
                return repo.GetActiveEmergencyId(userId);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in GetActiveEmergencyId: {ex.Message}");
                return null;
            }
        }

        /// <summary>
        /// Get provider information by provider ID (from User table)
        /// </summary>
        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public string GetProviderInfo(int providerId)
        {
            try
            {
                var provider = userService.GetUserById(providerId);
                if (provider != null)
                {
                    var providerInfo = new
                    {
                        provider.FirstName,
                        provider.LastName,
                        provider.EmailAddress,
                        provider.CellphoneNumber
                    };
                    return new JavaScriptSerializer().Serialize(providerInfo);
                }
                return null;
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error in GetProviderInfo: {ex.Message}");
                return null;
            }
        }
    }
}