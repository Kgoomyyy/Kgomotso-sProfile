using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.Script.Serialization;
using System.Web.UI;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        private readonly AppointmentService _appointmentService = new AppointmentService();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Handle AJAX first
            if (IsAjaxRequest())
            {
                HandleAjaxRequests();
                return; // IMPORTANT: stop normal page lifecycle for AJAX
            }

            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                LoadAppointments();
                LoadNotifications();

                // Clear any previous user's notifications from localStorage
                ClientScript.RegisterStartupScript(this.GetType(), "ClearOldNotifications",
                    "<script>localStorage.removeItem('notifications');</script>");

                // Set min date for date input
                DateTime today = DateTime.Today;
                string todayFormatted = today.ToString("yyyy-MM-dd");
                hfSelectedDate.Attributes.Add("min", todayFormatted);
            }
        }

        private bool IsAjaxRequest()
        {
            // Simple way: AJAX posts have "action" form field
            return !string.IsNullOrEmpty(Request.Form["action"]);
        }

        private void HandleAjaxRequests()
        {
            string action = Request.Form["action"];

            if (!string.IsNullOrEmpty(action))
            {
                switch (action)
                {
                    case "delete":
                        DeleteAppointment();
                        break;
                    case "getAppointment":
                        GetAppointmentForEdit();
                        break;
                    case "updateAppointment":
                        UpdateAppointment();
                        break;
                    case "loadNotifications": // Add this case
                        LoadNotificationsAjax();
                        break;
                    default:
                        break;
                }
            }
        }

        private void DeleteAppointment()
        {
            if (Session["UserID"] == null)
            {
                Response.Write("error|Not authenticated");
                Response.End();
                return;
            }

            if (int.TryParse(Request.Form["appointmentId"], out int appointmentId))
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                bool deleted = _appointmentService.DeleteAppointment(appointmentId, userId);

                if (deleted)
                    Response.Write("success|Appointment deleted successfully");
                else
                    Response.Write("error|Failed to delete appointment");
            }
            else
            {
                Response.Write("error|Invalid appointment ID");
            }

            Response.End();
        }

        private void GetAppointmentForEdit()
        {
            if (Session["UserID"] == null)
            {
                Response.Write("error|Not authenticated");
                Response.End();
                return;
            }

            if (int.TryParse(Request.Form["appointmentId"], out int appointmentId))
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                var appointment = _appointmentService.GetAppointmentById(appointmentId, userId);

                if (appointment != null)
                {
                    var appointmentData = new
                    {
                        AppointmentID = appointment.AppointmentID,
                        Date = appointment.Date.ToString("yyyy-MM-dd"),
                        Time = appointment.Time.ToString(@"hh\:mm"),
                        Description = appointment.Description
                    };

                    string json = new JavaScriptSerializer().Serialize(appointmentData);
                    Response.Write("success|" + json);
                }
                else
                {
                    Response.Write("error|Appointment not found");
                }
            }
            else
            {
                Response.Write("error|Invalid appointment ID");
            }

            Response.End();
        }

        private void UpdateAppointment()
        {
            if (Session["UserID"] == null)
            {
                Response.Write("error|Not authenticated");
                Response.End();
                return;
            }

            if (int.TryParse(Request.Form["appointmentId"], out int appointmentId))
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                DateTime date;
                TimeSpan time;
                try
                {
                    date = DateTime.Parse(Request.Form["date"]);
                    time = TimeSpan.Parse(Request.Form["time"]);
                }
                catch
                {
                    Response.Write("error|Invalid date/time format");
                    Response.End();
                    return;
                }

                var appointment = new Appointment
                {
                    AppointmentID = appointmentId,
                    UserID = userId,
                    Date = date,
                    Time = time,
                    Description = Request.Form["description"]
                };

                if (_appointmentService.UpdateAppointment(appointment))
                    Response.Write("success|Appointment updated successfully");
                else
                    Response.Write("error|Failed to update appointment");
            }
            else
            {
                Response.Write("error|Invalid appointment ID");
            }

            Response.End();
        }

        private void LoadAppointments()
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            // Get ONLY the logged-in user's appointments
            var appointments = _appointmentService.GetAppointmentsByUser(userId);

            var formattedAppointments = appointments.Select(a => new
            {
                AppointmentID = a.AppointmentID,
                Date = a.Date.ToString("yyyy-MM-dd"),
                Time = a.Time.ToString(@"hh\:mm"),
                Description = a.Description
            }).ToList();

            string jsonAppointments = new JavaScriptSerializer().Serialize(formattedAppointments);
            bool hasAppointments = appointments.Count > 0;

            // This sends ONLY the current user's appointments to the front-end
            ClientScript.RegisterStartupScript(this.GetType(), "LoadAppointments",
                $"<script>var dbAppointments = {jsonAppointments}; var hasAppointments = {hasAppointments.ToString().ToLower()};</script>");
        }

        // NEW METHOD: Load notifications for current user only
        // This sends user-specific appointment data to your existing front-end code
        private void LoadNotifications()
        {
            if (Session["UserID"] == null)
            {
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);

            // Get ONLY the logged-in user's appointments
            var appointments = _appointmentService.GetAppointmentsByUser(userId);

            // Filter for upcoming appointments within 24 hours for THIS USER ONLY
            DateTime now = DateTime.Now;
            DateTime next24Hours = now.AddHours(24);

            var upcomingAppointments = appointments
                .Where(a => {
                    DateTime appointmentDateTime = a.Date.Add(a.Time);
                    return appointmentDateTime >= now && appointmentDateTime <= next24Hours;
                })
                .Select(a => new
                {
                    AppointmentID = a.AppointmentID,
                    Date = a.Date.ToString("yyyy-MM-dd"),
                    Time = a.Time.ToString(@"hh\:mm"),
                    Description = a.Description
                }).ToList();

            string jsonNotifications = new JavaScriptSerializer().Serialize(upcomingAppointments);

            // Send ONLY the current user's upcoming appointments to front-end
            ClientScript.RegisterStartupScript(this.GetType(), "LoadUserNotifications",
                $"<script>var userAppointments = {jsonNotifications};</script>");
        }

        // NEW METHOD: AJAX endpoint for loading notifications
        private void LoadNotificationsAjax()
        {
            if (Session["UserID"] == null)
            {
                Response.Write("error|Not authenticated");
                Response.End();
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            var appointments = _appointmentService.GetAppointmentsByUser(userId);

            // Filter for upcoming appointments (within next 24 hours)
            DateTime now = DateTime.Now;
            DateTime tomorrow = now.AddDays(1);

            var upcomingAppointments = appointments
                .Where(a => {
                    DateTime appointmentDateTime = a.Date.Add(a.Time);
                    return appointmentDateTime >= now && appointmentDateTime <= tomorrow;
                })
                .OrderBy(a => a.Date)
                .ThenBy(a => a.Time)
                .Select(a => new
                {
                    AppointmentID = a.AppointmentID,
                    Date = a.Date.ToString("yyyy-MM-dd"),
                    Time = a.Time.ToString(@"hh\:mm"),
                    Description = a.Description
                })
                .ToList();

            string json = new JavaScriptSerializer().Serialize(upcomingAppointments);
            Response.Write("success|" + json);
            Response.End();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            Appointment appointment = new Appointment
            {
                UserID = userId,
                Date = DateTime.Parse(hfSelectedDate.Text),
                Time = TimeSpan.Parse(hfTime.Text),
                Description = hfPurpose.Text
            };

            if (_appointmentService.SaveAppointment(appointment))
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "toastSuccess",
                    "showToast('Appointment saved successfully!', 'success'); loadNotifications();", true);
                LoadAppointments();
            }
            else
            {
                ScriptManager.RegisterStartupScript(this.Page, this.GetType(), "toastError",
                    "showToast('Error saving appointment.', 'error');", true);
            }
        }

        protected void btnDeleteHidden_Click(object sender, EventArgs e)
        {

        }
    }
}