using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;

namespace WebApplication1.Services
{
    public abstract class BaseService
    {
        protected string connStr;

        public BaseService()
        {
            connStr = ConfigurationManager.ConnectionStrings["MumAlertDB"].ConnectionString;
        }

        public SqlConnection GetConnection()
        {
            return new SqlConnection(connStr);
        }
    }
}