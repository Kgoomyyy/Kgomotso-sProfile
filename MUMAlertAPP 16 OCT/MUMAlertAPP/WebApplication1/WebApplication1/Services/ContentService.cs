using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class ContentService : BaseService
    {
        // Get all content entries
        public List<ContentItem> GetAllContent()
        {
            List<ContentItem> content = new List<ContentItem>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("sp_GetAllContent", conn)
                {
                    CommandType = CommandType.StoredProcedure
                };

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        content.Add(new ContentItem
                        {
                            ContentID = Convert.ToInt32(reader["ContentID"]),
                            Title = reader["Title"].ToString(),
                            ContentText = reader["ContentText"].ToString(),
                            ContentType = reader["ContentType"].ToString(),
                            Category = reader["Category"].ToString(),
                            Priority = reader["Priority"].ToString(),
                            IsPublished = Convert.ToBoolean(reader["IsPublished"]),
                            PublishedDate = reader["PublishedDate"] != DBNull.Value ? Convert.ToDateTime(reader["PublishedDate"]) : (DateTime?)null,
                            CreatedBy = Convert.ToInt32(reader["CreatedBy"]),
                            CreatedDate = Convert.ToDateTime(reader["CreatedDate"]),
                            ModifiedBy = reader["ModifiedBy"] != DBNull.Value ? Convert.ToInt32(reader["ModifiedBy"]) : (int?)null,
                            ModifiedDate = reader["ModifiedDate"] != DBNull.Value ? Convert.ToDateTime(reader["ModifiedDate"]) : (DateTime?)null,
                            ExpiryDate = reader["ExpiryDate"] != DBNull.Value ? Convert.ToDateTime(reader["ExpiryDate"]) : (DateTime?)null,
                            ImageURL = reader["ImageURL"].ToString(),
                            Tags = reader["Tags"].ToString(),
                            ViewCount = Convert.ToInt32(reader["ViewCount"]),
                            CreatedByName = reader["CreatedByName"].ToString(),
                            ModifiedByName = reader["ModifiedByName"].ToString()
                        });
                    }
                }
            }
            return content;
        }

        // Get single content item by ID
        public ContentItem GetContentById(int contentId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("sp_GetContentById", conn)
                {
                    CommandType = CommandType.StoredProcedure
                };

                cmd.Parameters.AddWithValue("@ContentID", contentId);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        return new ContentItem
                        {
                            ContentID = Convert.ToInt32(reader["ContentID"]),
                            Title = reader["Title"].ToString(),
                            ContentText = reader["ContentText"].ToString(),
                            ContentType = reader["ContentType"].ToString(),
                            Category = reader["Category"].ToString(),
                            Priority = reader["Priority"].ToString(),
                            IsPublished = Convert.ToBoolean(reader["IsPublished"]),
                            PublishedDate = reader["PublishedDate"] != DBNull.Value ? Convert.ToDateTime(reader["PublishedDate"]) : (DateTime?)null,
                            CreatedBy = Convert.ToInt32(reader["CreatedBy"]),
                            CreatedDate = Convert.ToDateTime(reader["CreatedDate"]),
                            ModifiedBy = reader["ModifiedBy"] != DBNull.Value ? Convert.ToInt32(reader["ModifiedBy"]) : (int?)null,
                            ModifiedDate = reader["ModifiedDate"] != DBNull.Value ? Convert.ToDateTime(reader["ModifiedDate"]) : (DateTime?)null,
                            ExpiryDate = reader["ExpiryDate"] != DBNull.Value ? Convert.ToDateTime(reader["ExpiryDate"]) : (DateTime?)null,
                            ImageURL = reader["ImageURL"].ToString(),
                            Tags = reader["Tags"].ToString(),
                            ViewCount = Convert.ToInt32(reader["ViewCount"])
                        };
                    }
                }
            }
            return null;
        }

        // Insert new content
        public int InsertContent(ContentItem content, int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("sp_InsertContent", conn)
                {
                    CommandType = CommandType.StoredProcedure
                };

                cmd.Parameters.AddWithValue("@Title", content.Title);
                cmd.Parameters.AddWithValue("@ContentText", content.ContentText);
                cmd.Parameters.AddWithValue("@ContentType", content.ContentType);
                cmd.Parameters.AddWithValue("@Category", content.Category);
                cmd.Parameters.AddWithValue("@Priority", content.Priority);
                cmd.Parameters.AddWithValue("@IsPublished", content.IsPublished);
                cmd.Parameters.AddWithValue("@ExpiryDate", (object)content.ExpiryDate ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@ImageURL", (object)content.ImageURL ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Tags", (object)content.Tags ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@CreatedBy", userId);

                object result = cmd.ExecuteScalar();
                return Convert.ToInt32(result);
            }
        }

        // Update existing content
        public bool UpdateContent(ContentItem content, int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("sp_UpdateContent", conn)
                {
                    CommandType = CommandType.StoredProcedure
                };

                cmd.Parameters.AddWithValue("@ContentID", content.ContentID);
                cmd.Parameters.AddWithValue("@Title", content.Title);
                cmd.Parameters.AddWithValue("@ContentText", content.ContentText);
                cmd.Parameters.AddWithValue("@ContentType", content.ContentType);
                cmd.Parameters.AddWithValue("@Category", content.Category);
                cmd.Parameters.AddWithValue("@Priority", content.Priority);
                cmd.Parameters.AddWithValue("@IsPublished", content.IsPublished);
                cmd.Parameters.AddWithValue("@ExpiryDate", (object)content.ExpiryDate ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@ImageURL", (object)content.ImageURL ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@Tags", (object)content.Tags ?? DBNull.Value);
                cmd.Parameters.AddWithValue("@ModifiedBy", userId);

                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // Delete content
        public bool DeleteContent(int contentId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("sp_DeleteContent", conn)
                {
                    CommandType = CommandType.StoredProcedure
                };

                cmd.Parameters.AddWithValue("@ContentID", contentId);

                return cmd.ExecuteNonQuery() > 0;
            }
        }

        public List<ContentItem> GetPublishedContentByCategory(string category)
        {
            List<ContentItem> content = new List<ContentItem>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    @"SELECT ContentID, Title, ContentText 
              FROM dbo.ContentItems 
              WHERE IsPublished = 1 AND Category = @Category 
              ORDER BY Priority DESC",
                    conn);

                cmd.Parameters.AddWithValue("@Category", category);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        content.Add(new ContentItem
                        {
                            ContentID = Convert.ToInt32(reader["ContentID"]),
                            Title = reader["Title"].ToString(),
                            ContentText = reader["ContentText"].ToString()
                        });
                    }
                }
            }

            return content;
        }


    }
}
