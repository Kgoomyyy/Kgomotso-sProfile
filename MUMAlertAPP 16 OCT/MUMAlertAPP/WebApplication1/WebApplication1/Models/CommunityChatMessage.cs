using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Models
{
    public class CommunityChatMessage
    {
        public int CommunityChatID { get; set; }
        public int UserID { get; set; }
        public string UserName { get; set; }
        public string MessageText { get; set; }
        public string Category { get; set; }
        public bool IsAnonymous { get; set; }
        public DateTime DatePosted { get; set; }

        public int HeartCount { get; set; } = 0;
        public int ReportCount { get; set; } = 0;
    }
}