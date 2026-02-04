using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;


namespace WebApplication1.Models
{
    public class PregnantWomen
    {
        public int UserID { get; set; }
        public string Stage { get; set; }
        public string MedicalHistory { get; set; }
        public int Weeks { get; set; }

        public DateTime? StartDate { get; set; }
        public int PregnantWomanID { get; internal set; }
    }
}