using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Text;
using WebApplication1.Models;

namespace WebApplication1.Services
{
    public class AppointmentService : BaseService
    {
        public bool SaveAppointment(Appointment appointment)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = @"INSERT INTO SetAppointment (UserID, Date, Time, Description)
                                 VALUES (@UserID, @Date, @Time, @Description)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", appointment.UserID);
                    cmd.Parameters.AddWithValue("@Date", appointment.Date);
                    cmd.Parameters.AddWithValue("@Time", appointment.Time);
                    cmd.Parameters.AddWithValue("@Description", appointment.Description ?? (object)DBNull.Value);
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public List<Appointment> GetAppointmentsByUser(int userId)
        {
            var appointments = new List<Appointment>();
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = "SELECT AppointmentID, UserID, Date, Time, Description FROM SetAppointment WHERE UserID = @UserID ORDER BY Date, Time";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            appointments.Add(new Appointment
                            {
                                AppointmentID = Convert.ToInt32(reader["AppointmentID"]),
                                UserID = Convert.ToInt32(reader["UserID"]),
                                Date = Convert.ToDateTime(reader["Date"]),
                                Time = (TimeSpan)reader["Time"],
                                Description = reader["Description"].ToString()
                            });
                        }
                    }
                }
            }
            return appointments;
        }

        public Appointment GetAppointmentById(int appointmentId, int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = "SELECT AppointmentID, UserID, Date, Time, Description FROM SetAppointment WHERE AppointmentID = @AppointmentID AND UserID = @UserID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@AppointmentID", appointmentId);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            return new Appointment
                            {
                                AppointmentID = Convert.ToInt32(reader["AppointmentID"]),
                                UserID = Convert.ToInt32(reader["UserID"]),
                                Date = Convert.ToDateTime(reader["Date"]),
                                Time = (TimeSpan)reader["Time"],
                                Description = reader["Description"].ToString()
                            };
                        }
                    }
                }
            }
            return null;
        }

        public bool UpdateAppointment(Appointment appointment)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = @"UPDATE SetAppointment 
                                SET Date = @Date, Time = @Time, Description = @Description
                                WHERE AppointmentID = @AppointmentID AND UserID = @UserID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@AppointmentID", appointment.AppointmentID);
                    cmd.Parameters.AddWithValue("@UserID", appointment.UserID);
                    cmd.Parameters.AddWithValue("@Date", appointment.Date);
                    cmd.Parameters.AddWithValue("@Time", appointment.Time);
                    cmd.Parameters.AddWithValue("@Description", appointment.Description ?? (object)DBNull.Value);
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public bool DeleteAppointment(int appointmentId, int userId)
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = "DELETE FROM SetAppointment WHERE AppointmentID = @AppointmentID AND UserID = @UserID";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@AppointmentID", appointmentId);
                    cmd.Parameters.AddWithValue("@UserID", userId);
                    return cmd.ExecuteNonQuery() > 0;
                }
            }
        }

        public int GetUpcomingAppointmentsCount()
        {
            using (SqlConnection conn = GetConnection())
            {
                conn.Open();
                string query = "SELECT COUNT(*) FROM SetAppointment WHERE Date >= @Today";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Today", DateTime.Today);
                    return (int)cmd.ExecuteScalar();
                }
            }
        }
    }
}