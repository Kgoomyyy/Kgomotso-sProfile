using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;

namespace WebApplication1
{
    public partial class Register : System.Web.UI.Page
    {
        
        private WebApplication1.Services.UserService userService = new WebApplication1.Services.UserService();
        private WebApplication1.Services.RoleService roleService = new WebApplication1.Services.RoleService();
        
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                LoadRoles();
            }

        }
        private void LoadRoles()
        {
            var roles = roleService.GetAllRoles();
            ddlRole.DataSource = roles;
            ddlRole.DataTextField = "Description";
            ddlRole.DataValueField = "RoleID";
            ddlRole.DataBind();


            ddlRole.Items.Insert(0, new ListItem("-- Select Role --", "0"));
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            try
            {
                if (Page.IsValid)
                {
                    User newUser = new User
                    {
                        FirstName = txtFirstName.Text,
                        LastName = txtLastName.Text,
                        IDNumber = txtIDNumber.Text,
                        EmailAddress = txtEmail.Text,
                        CellphoneNumber = txtCellphone.Text,
                        Password = txtPassword.Text,
                        Location = txtLocation.Text,
                        RoleID = int.Parse(ddlRole.SelectedValue)
                    };

                    if (userService.RegisterUser(newUser))
                    {
                        ClientScript.RegisterStartupScript(this.GetType(), "SuccessPopup", "showSuccessPopup();", true);
                    }
                    else
                    {
                        lblMessage.Text = "Registration failed. Please try again.";
                    }
                }

            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }
    }
}