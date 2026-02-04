using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm5 : System.Web.UI.Page
    {
        private WebApplication1.Services.DashboardService _dashboardService = new WebApplication1.Services.DashboardService();
        AppointmentService appointmentServices = new AppointmentService();
        EmergencyRepository emergencyRepository = new EmergencyRepository();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStatistics();
            }
        }

        private void LoadDashboardStatistics()
        {
            try
            {
                var statistics = _dashboardService.GetDashboardStatistics();


                lblActiveUsers.Text = statistics.ActiveUsersCount.ToString();
                lblAppointments.Text = Convert.ToString(appointmentServices.GetUpcomingAppointmentsCount());
                lblEmergencyAlerts.Text = Convert.ToString(emergencyRepository.GetTodayEmergencyAlertsCount());            }
            catch (Exception ex)
            {
                // Log the error (you might want to use a logging framework)
                System.Diagnostics.Debug.WriteLine("Error loading dashboard statistics: " + ex.Message);

                // Set default values in case of error
                lblActiveUsers.Text = "N/A";
                lblAppointments.Text = "N/A";
                lblEmergencyAlerts.Text = "N/A";
            }
        }
    }
}