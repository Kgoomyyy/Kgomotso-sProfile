using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Models
{
    public class AdoptionService
    {
        public int CenterID { get; set; }
        public string CenterName { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public double Latitude { get; set; }
        public double Longitude { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public string Services { get; set; }
        public string OperatingHours { get; set; }
        public string Status { get; set; }

        public string StatusClass
        {
            get
            {
                if (string.IsNullOrWhiteSpace(Status))
                    return "status-unknown";

                switch (Status.Trim().ToLower())
                {
                    case "active":
                    case "open":
                        return "status-active";

                    case "closed":
                        return "status-closed";

                    case "inactive":
                        return "status-inactive";

                    default:
                        return "status-unknown";
                }
            }
        }

        public string Location
        {
            get
            {
                if (string.IsNullOrEmpty(Address) && string.IsNullOrEmpty(City))
                    return "Location not specified";

                if (string.IsNullOrEmpty(Address))
                    return City;

                if (string.IsNullOrEmpty(City))
                    return Address;

                return $"{Address}, {City}";
            }

        }
    }

}