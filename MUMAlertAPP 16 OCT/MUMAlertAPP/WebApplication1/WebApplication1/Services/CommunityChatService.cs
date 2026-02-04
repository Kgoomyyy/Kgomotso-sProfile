using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class CommunityChatService : BaseService
    {
        public List<CommunityChatMessage> GetRecentMessages(int count)
        {
            List<CommunityChatMessage> messages = new List<CommunityChatMessage>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                 @"SELECT TOP (@Count) 
             c.CommunityChatID, 
             c.UserID, 
             c.Message AS MessageText, 
             c.Category, 
             c.IsAnonymous, 
             c.DatePosted, 
             c.HeartCount,
             u.FirstName + ' ' + u.LastName AS UserName,
             (SELECT COUNT(*) FROM CommunityChatReport r WHERE r.CommunityChatID = c.CommunityChatID) AS ReportCount
          FROM CommunityChat c
          INNER JOIN [User] u ON c.UserID = u.UserID
          WHERE ISNULL(c.IsDeleted, 0) != 1
          ORDER BY c.DatePosted DESC", conn);

                cmd.Parameters.AddWithValue("@Count", count);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        messages.Add(new CommunityChatMessage
                        {
                            CommunityChatID = Convert.ToInt32(reader["CommunityChatID"]),
                            UserID = Convert.ToInt32(reader["UserID"]),
                            UserName = reader["UserName"].ToString(),
                            MessageText = reader["MessageText"].ToString(),
                            Category = reader["Category"].ToString(),
                            IsAnonymous = Convert.ToBoolean(reader["IsAnonymous"]),
                            DatePosted = Convert.ToDateTime(reader["DatePosted"]),
                            HeartCount = Convert.ToInt32(reader["HeartCount"])
                        });
                    }
                }
            }
            return messages;
        }



        public bool PostMessage(CommunityChatMessage message)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO CommunityChat 
              (UserID, Message, Category, IsAnonymous, DatePosted, HeartCount, IsDeleted)
              VALUES (@UserID, @Message, @Category, @IsAnonymous, @DatePosted, @HeartCount, @IsDeleted)", conn);

                cmd.Parameters.AddWithValue("@UserID", message.UserID);
                cmd.Parameters.AddWithValue("@Message", message.MessageText);
                cmd.Parameters.AddWithValue("@Category", message.Category);
                cmd.Parameters.AddWithValue("@IsAnonymous", message.IsAnonymous);
                cmd.Parameters.AddWithValue("@DatePosted", message.DatePosted);
                cmd.Parameters.AddWithValue("@HeartCount", message.HeartCount);
                cmd.Parameters.AddWithValue("@IsDeleted", 0);

                return cmd.ExecuteNonQuery() > 0;
            }
        }


        public void AddHeart(int messageId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    "UPDATE CommunityChat SET HeartCount = HeartCount + 1 WHERE CommunityChatID = @ID", conn);
                cmd.Parameters.AddWithValue("@ID", messageId);
                cmd.ExecuteNonQuery();
            }
        }

        public void AddReply(int messageId, int userId, string replyText)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO CommunityChatReply (CommunityChatID, UserID, ReplyText, DatePosted)
              VALUES (@MessageID, @UserID, @ReplyText, @DatePosted)", conn);

                cmd.Parameters.AddWithValue("@MessageID", messageId);
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@ReplyText", replyText);
                cmd.Parameters.AddWithValue("@DatePosted", DateTime.Now);

                cmd.ExecuteNonQuery();
            }
        }

        public void ReportMessage(int messageId, int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    @"INSERT INTO CommunityChatReport (CommunityChatID, ReporterUserID)
              VALUES (@MessageID, @ReporterUserID)", conn);

                cmd.Parameters.AddWithValue("@MessageID", messageId);
                cmd.Parameters.AddWithValue("@ReporterUserID", userId);

                cmd.ExecuteNonQuery();
            }
        }

        public List<CommunityChatReply> GetReplies(int messageId)
        {
            List<CommunityChatReply> replies = new List<CommunityChatReply>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(
                    @"SELECT r.ReplyID, 
                     r.CommunityChatID, 
                     r.UserID, 
                     r.ReplyText, 
                     r.DatePosted,
                     u.FirstName + ' ' + u.LastName AS UserName
              FROM CommunityChatReply r
              INNER JOIN [User] u ON r.UserID = u.UserID
              INNER JOIN CommunityChat c ON r.CommunityChatID = c.CommunityChatID
              WHERE r.CommunityChatID = @MessageID
                AND ISNULL(c.IsDeleted, 0) != 1    -- 👈 Check parent message's deletion status
              ORDER BY r.DatePosted ASC", conn);

                cmd.Parameters.AddWithValue("@MessageID", messageId);

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    while (reader.Read())
                    {
                        replies.Add(new CommunityChatReply
                        {
                            ReplyID = Convert.ToInt32(reader["ReplyID"]),
                            CommunityChatID = Convert.ToInt32(reader["CommunityChatID"]),
                            UserID = Convert.ToInt32(reader["UserID"]),
                            UserName = reader["UserName"].ToString(),
                            ReplyText = reader["ReplyText"].ToString(),
                            DatePosted = Convert.ToDateTime(reader["DatePosted"])
                        });
                    }
                }
            }

            return replies;
        }

    }

}