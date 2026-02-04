using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Models
{
    public class NextOfKin
    {
        public int NextOfKinID { get; set; }
        public int UserID { get; set; }
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string Relationship { get; set; }
        public string PhoneNumber { get; set; }
        public string Address { get; set; }
        public bool IsPrimary { get; set; }

        public string Email { get; set; }

        public string IsPrimaryText
        {
            get { return IsPrimary ? "Yes" : "No"; }
        }


    }

   
}