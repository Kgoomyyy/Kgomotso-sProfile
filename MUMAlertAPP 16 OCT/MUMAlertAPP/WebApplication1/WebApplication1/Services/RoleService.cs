using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class RoleService:BaseService
    {
        public List<Role> GetAllRoles()
        {
            List<Role> roles = new List<Role>();

            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                SqlCommand cmd = new SqlCommand("SELECT RoleID, Description FROM Role", conn);
                SqlDataReader reader = cmd.ExecuteReader();

                while (reader.Read())
                {
                    roles.Add(new Role
                    {
                        RoleID = (int)reader["RoleID"],
                        Description = reader["Description"].ToString()
                    });
                }
            }
            return roles;
        }
    }
}
