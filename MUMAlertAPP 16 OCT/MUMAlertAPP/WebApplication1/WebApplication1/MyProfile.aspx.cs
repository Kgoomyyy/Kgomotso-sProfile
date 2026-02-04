using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Profile;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm4 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
                if (!IsPostBack)
                {
                    string today = DateTime.Now.ToString("yyyy-MM-dd");
                    txtStartDate.Attributes["min"] = today;
                    txtStartDate.Attributes["max"] = today;
                    txtStartDate.Text = today;


                if (Session["UserName"] != null && Session["UserLastName"] != null)
                    {
                        txtFirstName.Text = Session["UserName"].ToString();
                        txtLastName.Text = Session["UserLastName"].ToString();


                        profileName.InnerText = $"{txtFirstName.Text} {txtLastName.Text}";
                        txtFirstName.ReadOnly = true;
                        txtLastName.ReadOnly = true;
                    }
                    else
                    {

                        Response.Redirect("Login.aspx");
                    }
                }
          
        }

       
        protected void btnNext_Click1(object sender, EventArgs e)
        {
            PregnantWomen profile = new PregnantWomen
            {
                UserID = Convert.ToInt32(Session["UserID"]), // assuming user is logged in
                Stage = ddlStage.Text,
                MedicalHistory = txtMedicalHistory.Text,
                Weeks = int.TryParse(txtWeeks.Text, out int weeks) ? weeks : 0,
                StartDate = DateTime.TryParse(txtStartDate.Text, out DateTime sDate) ? sDate : (DateTime?)null


            };

            Session["PregnantProfile"] = profile;

            // Redirect to Next of Kin page
            Response.Redirect("NextOfKin.aspx");
        }
    }
}

