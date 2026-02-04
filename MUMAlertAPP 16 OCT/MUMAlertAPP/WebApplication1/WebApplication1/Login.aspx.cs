using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;

namespace WebApplication1
{
    public partial class Login : System.Web.UI.Page
    {

        private WebApplication1.Services.UserService userService = new WebApplication1.Services.UserService();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
      
        }

        protected void btnLogin_Click1(object sender, EventArgs e)
        {
            User user = userService.LoginUser(txtEmail.Text, txtPassword.Text);

            if (user != null)
            {
                Session["UserID"] = user.UserID;
                Session["RoleID"] = user.RoleID;
                Session["UserName"] = user.FirstName;
                Session["UserLastName"] = user.LastName;

                // Redirect based on RoleID
                switch (user.RoleID)
                {
                    case 1: // System Admin
                        Response.Redirect("AdminDash.aspx");
                        break;
                    case 2: // Health Provider
                        Response.Redirect("ProviderDashboard.aspx");
                        break;
                    case 3: // Pregnant Woman
                        if (!userService.HasProfile(user.UserID))
                        {
                            Response.Redirect("MyProfile.aspx");
                        }
                        else
                        {
                            Response.Redirect("PregDashboard.aspx");
                        }
                        break;
                    case 4: // Community Leader
                        Response.Redirect("CommunityLeaderPage.aspx");
                        break;
                    case 5: // Adoption Agency
                        Response.Redirect("AdoptionAgencyPage.aspx");
                        break;
                    default:
                        lblMessage.Text = "Invalid role assigned. Contact support.";
                        lblMessage.CssClass = "error";
                        break;
                }
            }
            else
            {
                lblMessage.Text = "Invalid email or password.";
                lblMessage.CssClass = "error";
            }
        }
    }
}