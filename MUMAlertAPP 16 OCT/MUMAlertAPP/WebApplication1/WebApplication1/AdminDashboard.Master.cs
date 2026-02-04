using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class AdminDashboard : System.Web.UI.MasterPage
    {
        private UserService _userService = new UserService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadQuickStats();
            }
        }

        private void LoadQuickStats()
        {
            try
            {
                // Get total users count
                List<User> allUsers = _userService.GetUsers("", null, null);
                lblTotalUsers.Text = allUsers.Count.ToString();


                lblNewUsersToday.Text = "0";
                lblActiveUsers.Text = allUsers.Count.ToString();
            }
            catch (Exception ex)
            {
                lblTotalUsers.Text = "0";
                lblNewUsersToday.Text = "0";
                lblActiveUsers.Text = "0";

                System.Diagnostics.Debug.WriteLine("Error loading quick stats: " + ex.Message);
            }
        }
        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            try
            {
                // Clear session data
                Session.Clear();
                Session.Abandon();

                // Sign out from Forms Authentication (if using)
                FormsAuthentication.SignOut();

                // Clear authentication cookie
                if (Request.Cookies[FormsAuthentication.FormsCookieName] != null)
                {
                    var cookie = new System.Web.HttpCookie(FormsAuthentication.FormsCookieName, "")
                    {
                        Expires = DateTime.Now.AddYears(-1)
                    };
                    Response.Cookies.Add(cookie);
                }

                // Redirect to login page
                Response.Redirect("~/Login.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (Exception ex)
            {
                // Log the error (you can use your preferred logging method)
                System.Diagnostics.Debug.WriteLine("Logout error: " + ex.Message);

                // Still redirect to login even if there's an error
                Response.Redirect("~/Login.aspx", false);
            }
        }
    }
}