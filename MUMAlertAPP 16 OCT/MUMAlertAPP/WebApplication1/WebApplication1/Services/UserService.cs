using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;
using WebApplication1.Services;


namespace WebApplication1.Services
{
    public class UserService : BaseService
    {

        private HealthcareProviderService _providerService = new HealthcareProviderService();

        public bool RegisterUser(User user)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();

                // Insert user and return their new ID
                SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO [User]
                    (FirstName, LastName, IDNumber, EmailAddress, CellphoneNumber, Password, Location, RoleID)
                    VALUES (@FirstName, @LastName, @IDNumber, @Email, @Cellphone, @Password, @Location, @RoleID);
                    SELECT SCOPE_IDENTITY();", conn);

                cmd.Parameters.AddWithValue("@FirstName", user.FirstName);
                cmd.Parameters.AddWithValue("@LastName", user.LastName);
                cmd.Parameters.AddWithValue("@IDNumber", user.IDNumber);
                cmd.Parameters.AddWithValue("@Email", user.EmailAddress);
                cmd.Parameters.AddWithValue("@Cellphone", user.CellphoneNumber);
                cmd.Parameters.AddWithValue("@Password", user.Password);
                cmd.Parameters.AddWithValue("@Location", user.Location);
                cmd.Parameters.AddWithValue("@RoleID", user.RoleID);

                object result = cmd.ExecuteScalar();

                // Check if insertion worked and return the new user ID
                if (result != null && int.TryParse(result.ToString(), out int newUserId))
                {
                    // ✅ If the user is a Healthcare Provider (RoleID == 2)
                    if (user.RoleID == 2)
                    {
                        var provider = new HealthcareProvider
                        {
                            Name = $"{user.FirstName} {user.LastName}",
                            Phone = user.CellphoneNumber,
                            Email = user.EmailAddress,
                            IsActive = true
                        };


                        _providerService.AddHealthcareProvider(provider);
                    }

                    return true;
                }

                return false;
            }
        }

        public List<User> GetUsers(string searchTerm = null, int? roleId = null, bool? isActive = null)
        {
            List<User> users = new List<User>();
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                StringBuilder query = new StringBuilder("SELECT UserID, FirstName, LastName, IDNumber, EmailAddress, CellphoneNumber, Location, RoleID FROM [User] WHERE 1=1");

                // Add search and filter conditions
                if (!string.IsNullOrEmpty(searchTerm))
                {
                    query.Append(" AND (FirstName LIKE @SearchTerm OR LastName LIKE @SearchTerm OR EmailAddress LIKE @SearchTerm OR IDNumber LIKE @SearchTerm)");
                }
                if (roleId.HasValue)
                {
                    query.Append(" AND RoleID = @RoleID");
                }


                SqlCommand cmd = new SqlCommand(query.ToString(), conn);

                // Add parameters if they exist
                if (!string.IsNullOrEmpty(searchTerm))
                {
                    cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
                }
                if (roleId.HasValue)
                {
                    cmd.Parameters.AddWithValue("@RoleID", roleId.Value);
                }


                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                {
                    users.Add(new User
                    {
                        UserID = Convert.ToInt32(reader["UserID"]),
                        FirstName = reader["FirstName"].ToString(),
                        LastName = reader["LastName"].ToString(),
                        IDNumber = reader["IDNumber"].ToString(),
                        EmailAddress = reader["EmailAddress"].ToString(),
                        CellphoneNumber = reader["CellphoneNumber"].ToString(),
                        Location = reader["Location"].ToString(),
                        RoleID = Convert.ToInt32(reader["RoleID"]),

                    });
                }
            }
            return users;
        }

        internal object GetUserByEmail(string v)
        {
            throw new NotImplementedException();
        }

        public User GetUserById(int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT UserID, FirstName, LastName, IDNumber, EmailAddress, CellphoneNumber, Location, RoleID, Password FROM [User] WHERE UserID = @UserID", conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new User
                    {
                        UserID = Convert.ToInt32(reader["UserID"]),
                        FirstName = reader["FirstName"].ToString(),
                        LastName = reader["LastName"].ToString(),
                        IDNumber = reader["IDNumber"].ToString(),
                        EmailAddress = reader["EmailAddress"].ToString(),
                        CellphoneNumber = reader["CellphoneNumber"].ToString(),
                        Location = reader["Location"].ToString(),
                        RoleID = Convert.ToInt32(reader["RoleID"]),
                        Password = reader["Password"].ToString(),

                    };
                }
            }
            return null;
        }

        public bool UpdateUser(User user)
{
    using (SqlConnection conn = GetConnection())
    {
        conn.Open();

        try
        {
            SqlCommand cmd = new SqlCommand(@"
                UPDATE [User] SET
                    FirstName = @FirstName,
                    LastName = @LastName,
                    IDNumber = @IDNumber,
                    EmailAddress = @Email,
                    CellphoneNumber = @Cellphone,
                    Location = @Location,
                    RoleID = @RoleID
                WHERE UserID = @UserID", conn);

            cmd.Parameters.AddWithValue("@FirstName", user.FirstName);
            cmd.Parameters.AddWithValue("@LastName", user.LastName);
            cmd.Parameters.AddWithValue("@IDNumber", user.IDNumber);
            cmd.Parameters.AddWithValue("@Email", user.EmailAddress);
            cmd.Parameters.AddWithValue("@Cellphone", user.CellphoneNumber);
            cmd.Parameters.AddWithValue("@Location", user.Location);
            cmd.Parameters.AddWithValue("@RoleID", user.RoleID);
            cmd.Parameters.AddWithValue("@UserID", user.UserID);

            return cmd.ExecuteNonQuery() > 0;
        }
        catch (SqlException ex)
        {
            // UNIQUE KEY VIOLATION (SQL Error 2627 or 2601)
            if (ex.Number == 2627 || ex.Number == 2601)
            {
                // Return false means duplicate
                return false;
            }

            // Any other SQL error should rethrow
            throw;
        }
    }
}


        public bool ArchiveUser(int userId, bool isArchived)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("UPDATE [User] SET IsActive = @IsArchived WHERE UserID = @UserID", conn);
                cmd.Parameters.AddWithValue("@IsArchived", !isArchived); // Toggle the status
                cmd.Parameters.AddWithValue("@UserID", userId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        public bool HasProfile(int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT COUNT(*) FROM PregnantWomen WHERE UserID = @UserID", conn);
                cmd.Parameters.AddWithValue("@UserID", userId);

                return Convert.ToInt32(cmd.ExecuteScalar()) > 0;
            }
        }

        private void EnsureSystemAdminRecord(SqlConnection conn, int userId)
        {
            // Check if admin already exists in SystemAdmin table
            SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM SystemAdmin WHERE UserID = @UserID", conn);
            checkCmd.Parameters.AddWithValue("@UserID", userId);

            int count = Convert.ToInt32(checkCmd.ExecuteScalar());

            if (count == 0)
            {
                SqlCommand insertCmd = new SqlCommand("INSERT INTO SystemAdmin (UserID) VALUES (@UserID)", conn);
                insertCmd.Parameters.AddWithValue("@UserID", userId);
                insertCmd.ExecuteNonQuery();
            }
        }

        public User LoginUser(string email, string password)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand(@"SELECT UserID, FirstName, LastName, EmailAddress, RoleID
                                                    FROM [User]
                                                    WHERE EmailAddress = @Email AND Password = @Password", conn);

                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new User
                    {
                        UserID = Convert.ToInt32(reader["UserID"]),
                        FirstName = reader["FirstName"].ToString(),
                        LastName = reader["LastName"].ToString(),
                        EmailAddress = reader["EmailAddress"].ToString(),
                        RoleID = Convert.ToInt32(reader["RoleID"])
                    };
                }
                return null;
            }
        }


        // In UserService.cs

        public User GetUserByEmailForReset(string email)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                // We select the UserID, EmailAddress, and CellphoneNumber
                SqlCommand cmd = new SqlCommand("SELECT UserID, EmailAddress, CellphoneNumber FROM [User] WHERE EmailAddress = @EmailAddress", conn);
                cmd.Parameters.AddWithValue("@EmailAddress", email);

                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    return new User
                    {
                        UserID = Convert.ToInt32(reader["UserID"]),
                        EmailAddress = reader["EmailAddress"].ToString(),
                        CellphoneNumber = reader["CellphoneNumber"].ToString(),
                    };
                }
            }
            return null;
        }

        public bool UpdateUserPassword(int userId, string newPassword)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                // NOTE: In a real app, you must hash the newPassword before saving it!
                SqlCommand cmd = new SqlCommand("UPDATE [User] SET Password = @NewPassword WHERE UserID = @UserID", conn);

                cmd.Parameters.AddWithValue("@NewPassword", newPassword);
                cmd.Parameters.AddWithValue("@UserID", userId);

                return cmd.ExecuteNonQuery() > 0;
            }
        }
    }
}