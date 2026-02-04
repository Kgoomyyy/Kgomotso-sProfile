using System;

namespace WebApplication1.Models
{
    public class EmergencyEvent
    {
        public int EmergencyID { get; set; }
        public int PregnantWomanID { get; set; }
        public DateTime TriggeredAt { get; set; }
        public string Status { get; set; }
        public int? AssignedProviderID { get; set; }
        public bool? AssignedAmbulanceAvailable { get; set; }
        public double? AmbulanceLatitude { get; set; }
        public double? AmbulanceLongitude { get; set; }
        public string Notes { get; set; }

        public DateTime? AcceptedAt { get; set; }
        public DateTime? DispatchedAt { get; set; }
        public DateTime? ArrivedAtPatientAt { get; set; }
        public DateTime? ArrivedAtHospitalAt { get; set; }
        public double? PatientLongitude { get; internal set; }
        public double? PatientLatitude { get; internal set; }
    }
}
