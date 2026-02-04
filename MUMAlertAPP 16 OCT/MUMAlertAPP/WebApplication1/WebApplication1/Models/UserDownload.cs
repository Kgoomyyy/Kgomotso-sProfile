using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.Models
{
    public class UserDownload
    {

        public int DownloadID { get; set; }
        public int UserID { get; set; }
        public string Trimester { get; set; }
        public string ContentIDs { get; set; } // CSV
        public string FileName { get; set; }
        public string FileType { get; set; }
        public DateTime DownloadDate { get; set; }
        public string FilePath { get; internal set; }
    }
}