using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm21 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEmergencyContacts();
            }
        }

        private void LoadEmergencyContacts()
        {
            try
            {
                // Get the current user's ID from session
                // Adjust this based on how you store user authentication
                if (Session["UserID"] != null)
                {
                    int userId = Convert.ToInt32(Session["UserID"]);

                    NextOfKinService service = new NextOfKinService();
                    List<NextOfKin> contacts = service.GetNextOfKinByUser(userId);

                    if (contacts != null && contacts.Count > 0)
                    {
                        // Sort so primary contact appears first
                        contacts = contacts.OrderByDescending(c => c.IsPrimary)
                                         .ThenBy(c => c.FirstName)
                                         .ToList();

                        rptContacts.DataSource = contacts;
                        rptContacts.DataBind();

                        pnlNoContacts.Visible = false;
                    }
                    else
                    {
                        rptContacts.DataSource = null;
                        rptContacts.DataBind();
                        pnlNoContacts.Visible = true;
                    }
                }
                else
                {
                    // User not logged in, redirect to login page
                    Response.Redirect("~/Login.aspx");
                }
            }
            catch (Exception ex)
            {
                // Log the error and show user-friendly message
                // You can add your logging mechanism here
                System.Diagnostics.Debug.WriteLine("Error loading contacts: " + ex.Message);

                pnlNoContacts.Visible = true;
                rptContacts.DataSource = null;
                rptContacts.DataBind();
            }
        }
    }
}