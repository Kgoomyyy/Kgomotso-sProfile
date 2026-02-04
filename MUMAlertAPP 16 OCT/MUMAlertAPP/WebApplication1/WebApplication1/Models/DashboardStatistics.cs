using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Models
{
    public class DashboardStatistics
    {
        public int ActiveUsersCount { get; set; }
        public int AppointmentsCount { get; set; }
        public int EmergencyAlertsCount { get; set; }
    }
}