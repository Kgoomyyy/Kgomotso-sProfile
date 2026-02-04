using System;
using WebApplication1.Services;
using WebApplication1.Models;

namespace WebApplication1
{
    public partial class WebForm10 : System.Web.UI.Page
    {
        private UserService userService = new UserService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx"); // fallback
                    return;
                }

                int userId = Convert.ToInt32(Session["UserID"]);
                LoadUser(userId);
            }
        }

        private void LoadUser(int userId)
        {
            User user = userService.GetUserById(userId);
            if (user != null)
            {
                lblUserName.Text = "Welcome, " + user.FirstName;

                // Personal Info
                txtFullName.Text = user.FirstName + " " + user.LastName;
                txtIDNumber.Text = user.IDNumber;
                txtDateOfBirth.Text = GetDateOfBirthFromID(user.IDNumber).ToString("yyyy-MM-dd");


                // Contact Info
                txtEmail.Text = user.EmailAddress;
                txtCellphone.Text = user.CellphoneNumber;
                txtLocation.Text = user.Location;

                // Additional Info
                txtAccountStatus.Text = user.IsActive ? "Active" : "Inactive";

                txtProfileCompletion.Text = "80%";
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserID"]);
            User existingUser = userService.GetUserById(userId);
            if (existingUser == null) return;

            existingUser.EmailAddress = txtEmail.Text.Trim();
            existingUser.CellphoneNumber = txtCellphone.Text.Trim();
            existingUser.Location = txtLocation.Text.Trim();

            bool success = userService.UpdateUser(existingUser);

            if (success)
            {
                Session["ProfileUpdated"] = true;
                Response.Redirect(Request.RawUrl);
            }
            else
            {
                // 🔥 Show duplicate error message

                lblError.Text="Email, cellphone number, or ID number already exists. Please enter different values";
            }
        }

        private DateTime GetDateOfBirthFromID(string idNumber)
        {
            if (string.IsNullOrWhiteSpace(idNumber) || idNumber.Length < 6)
                return DateTime.MinValue; // or handle error

            // Extract YYMMDD
            string yy = idNumber.Substring(0, 2);
            string mm = idNumber.Substring(2, 2);
            string dd = idNumber.Substring(4, 2);

            int year = int.Parse(yy);
            int month = int.Parse(mm);
            int day = int.Parse(dd);

            // Determine century: 00-21 -> 2000s, 22-99 -> 1900s
            year += (year <= DateTime.Now.Year % 100) ? 2000 : 1900;

            return new DateTime(year, month, day);
        }

    }
}
