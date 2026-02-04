using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Models
{
    public class CommunityChatReply
    {
        public int ReplyID { get; set; }
        public int CommunityChatID { get; set; }
        public int UserID { get; set; }
        public string UserName { get; set; }
        public string ReplyText { get; set; }
        public DateTime DatePosted { get; set; }
    }
}