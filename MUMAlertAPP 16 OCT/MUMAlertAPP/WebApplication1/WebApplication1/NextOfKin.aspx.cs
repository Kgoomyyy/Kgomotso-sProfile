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
    public partial class WebForm8 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("MyProfile.aspx");
        }

        protected void btnSaveContacts_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);

                // 1. Get Pregnant Profile from Session
                PregnantWomen profile = Session["PregnantProfile"] as PregnantWomen;
                if (profile == null)
                {
                    lblNote.Text = "⚠️ Profile data missing. Please start again.";
                    return;
                }

                // Save Pregnant Woman profile
                var pregnantService = new PregnantWomenService();
                pregnantService.SaveProfile(profile);

                // 2. Create Primary Next of Kin object
                NextOfKin primaryKin = new NextOfKin
                {
                    UserID = userId,
                    FirstName = txtEmergencyFirstName.Text,
                    LastName = txtEmergencyLastName.Text,
                    Relationship = ddlRelationship.SelectedValue,
                    PhoneNumber = txtEmergencyPhone.Text,
                    Email = txtEmergencyEmail.Text,
                    Address = txtAdd.Text,
                    IsPrimary = true
                };

                var kinService = new NextOfKinService();
                kinService.SaveNextOfKin(primaryKin);

                // 3. Save Secondary Next of Kin (only if filled)
                if (!string.IsNullOrWhiteSpace(txtSecondaryFirstName.Text) ||
                    !string.IsNullOrWhiteSpace(txtSecondaryLastName.Text) ||
                    !string.IsNullOrWhiteSpace(txtSecondaryPhone.Text))
                {
                    NextOfKin secondaryKin = new NextOfKin
                    {
                        UserID = userId,
                        FirstName = txtSecondaryFirstName.Text,
                        LastName = txtSecondaryLastName.Text,
                        Relationship = ddlSecondaryRelationship.SelectedValue,
                        PhoneNumber = txtSecondaryPhone.Text,
                        Email = txtSecondaryEmail.Text,
                        Address = txtAddr.Text,
                        IsPrimary = false
                    };
                    kinService.SaveNextOfKin(secondaryKin);
                }

                // Clear Session after saving
                Session.Remove("PregnantProfile");

                // Show success modal and redirect
                ScriptManager.RegisterStartupScript(this, GetType(), "showSuccessModal",
                    "showSuccessModal();", true);
            }
            catch (Exception ex)
            {
                lblNote.Text = "⚠️ Error saving profile: " + ex.Message;
            }
        }
    }
}