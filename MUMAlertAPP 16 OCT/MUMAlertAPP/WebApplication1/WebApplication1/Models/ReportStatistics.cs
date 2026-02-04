using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.Models
{
    public class ReportStatistics
    {
        public int PendingCount { get; set; }
        public int ReviewedCount { get; set; }
        public int DismissedCount { get; set; }
        public int EscalatedCount { get; set; }
        public int WeeklyReports { get; set; }
        public int MonthlyReports { get; set; }
    }
}