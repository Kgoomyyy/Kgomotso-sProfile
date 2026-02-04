using System;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections.Generic;
using WebApplication1.Models;
using WebApplication1.Services;


namespace WebApplication1
{
    public partial class WebForm7 : System.Web.UI.Page
    {
        private UserService _userService = new UserService();
        private RoleService _roleService = new RoleService();

        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                BindRoleDropdowns();
                BindUserGrid();
            }

        }

        private void BindUserGrid()
        {
            string searchTerm = txtSearch.Text.Trim();
            int? roleId = null;
            if (!string.IsNullOrEmpty(ddlRoleFilter.SelectedValue))
            {
                roleId = int.Parse(ddlRoleFilter.SelectedValue);
            }

            List<User> users = _userService.GetUsers(searchTerm, roleId, null);
            gvUsers.DataSource = users;
            gvUsers.DataBind();
            lblResultCount.Text = users.Count.ToString();
        }

        private void BindRoleDropdowns()
        {
            var roles = _roleService.GetAllRoles();
            ddlRoleFilter.DataSource = roles;
            ddlRoleFilter.DataTextField = "Description";
            ddlRoleFilter.DataValueField = "RoleID";
            ddlRoleFilter.DataBind();
            ddlRoleFilter.Items.Insert(0, new ListItem("All Roles", ""));

            ddlRole.DataSource = roles;
            ddlRole.DataTextField = "Description";
            ddlRole.DataValueField = "RoleID";
            ddlRole.DataBind();
            ddlRole.Items.Insert(0, new ListItem("Select Role", ""));
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindUserGrid();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = string.Empty;
            ddlRoleFilter.SelectedIndex = 0;
            BindUserGrid();
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {

            try
            {
                if (Page.IsValid)
                {
                    User user = new User
                    {
                        FirstName = txtFirstName.Text,
                        LastName = txtLastName.Text,
                        IDNumber = txtIDNumber.Text,
                        EmailAddress = txtEmail.Text,
                        CellphoneNumber = txtCellphone.Text,
                        Location = txtLocation.Text,
                        RoleID = int.Parse(ddlRole.SelectedValue),
                        Password = txtPassword.Text
                    };

                    if (!string.IsNullOrEmpty(hfUserID.Value))
                    {
                        user.UserID = int.Parse(hfUserID.Value);
                        if (_userService.UpdateUser(user))
                        {
                            lblMessage.Text = "User updated successfully.";
                            lblMessage.CssClass = "message-label success";
                        }
                        else
                        {
                            lblMessage.Text = "Error updating user.";
                            lblMessage.CssClass = "message-label error";
                        }
                    }
                    else
                    {
                        if (_userService.RegisterUser(user))
                        {
                            lblMessage.Text = "New user added successfully.";
                            lblMessage.CssClass = "message-label success";
                        }
                        else
                        {
                            lblMessage.Text = "Error adding new user.";
                            lblMessage.CssClass = "message-label error";
                        }
                    }

                    lblMessage.Visible = true;
                    BindUserGrid();
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "closeModal", "closeUserModal();", true);
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = ex.Message;
            }
        }

        protected void gvUsers_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvUsers.EditIndex = e.NewEditIndex;
            BindUserGrid(); // Re-bind to show the row in edit mode
        }

        // Handles the "Cancel" command
        protected void gvUsers_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvUsers.EditIndex = -1; // Exit edit mode
            BindUserGrid(); // Re-bind to return to display mode
        }

        protected void gvUsers_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int userId = Convert.ToInt32(gvUsers.DataKeys[e.RowIndex].Value);

            GridViewRow row = gvUsers.Rows[e.RowIndex];

            string firstName = ((TextBox)row.FindControl("txtEditFirstName")).Text;
            string lastName = ((TextBox)row.FindControl("txtEditLastName")).Text;
            string phone = ((TextBox)row.FindControl("txtEditPhone")).Text;
            string location = ((TextBox)row.FindControl("txtEditLocation")).Text;

            User user = _userService.GetUserById(userId);
            if (user != null)
            {
                user.FirstName = firstName;
                user.LastName = lastName;
                user.CellphoneNumber = phone;
                user.Location = location;

                _userService.UpdateUser(user);
            }

            gvUsers.EditIndex = -1;
            BindUserGrid();
        }


        protected void gvUsers_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ArchiveUser" || e.CommandName == "UnarchiveUser")
            {
                int userId = Convert.ToInt32(e.CommandArgument);
                User user = _userService.GetUserById(userId);
                if (user != null)
                {
                    _userService.ArchiveUser(userId, user.IsActive);
                    BindUserGrid();
                }
            }
        }
    }
}