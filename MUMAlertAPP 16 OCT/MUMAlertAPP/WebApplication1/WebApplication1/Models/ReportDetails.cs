using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.Models
{
    public class ReportDetails
    {
        public int ReportID { get; set; }
        public int CommunityChatID { get; set; }
        public int ReporterUserID { get; set; }
        public string ReporterName { get; set; }
        public string ReporterEmail { get; set; }
        public string ReportReason { get; set; }
        public string ReportDescription { get; set; }
        public string Priority { get; set; }
        public string Status { get; set; }
        public DateTime DateReported { get; set; }
        public int? ReviewedBy { get; set; }
        public DateTime? ReviewedDate { get; set; }
        public string AdminNotes { get; set; }
        public string ActionTaken { get; set; }
        public string MessageContent { get; set; }
        public int ReportedUserID { get; set; }
        public string ReportedUserName { get; set; }
        public string ReportedUserEmail { get; set; }
        public DateTime MessageDate { get; set; }
        public string ReviewedByName { get; set; }
    }
}