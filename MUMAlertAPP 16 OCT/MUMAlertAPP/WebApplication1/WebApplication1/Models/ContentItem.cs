using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WebApplication1.Models
{
    public class ContentItem
    {
        public int ContentID { get; set; }
        public string Title { get; set; }
        public string ContentText { get; set; }
        public string ContentType { get; set; }
        public string Category { get; set; }
        public string Priority { get; set; }
        public bool IsPublished { get; set; }
        public DateTime? PublishedDate { get; set; }
        public int CreatedBy { get; set; }
        public DateTime CreatedDate { get; set; }
        public int? ModifiedBy { get; set; }
        public DateTime? ModifiedDate { get; set; }
        public DateTime? ExpiryDate { get; set; }
        public string ImageURL { get; set; }
        public string Tags { get; set; }
        public int ViewCount { get; set; }
        public string CreatedByName { get; set; }
        public string ModifiedByName { get; set; }
    }
}
