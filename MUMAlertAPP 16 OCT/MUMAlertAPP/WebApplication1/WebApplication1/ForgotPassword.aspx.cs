// File: WebApplication1/ForgotPassword.aspx.cs

using System;
using System.Web.UI;
using WebApplication1.Services;
using WebApplication1.Models;
using System.Linq; // REQUIRED for FormatPhoneNumber

namespace WebApplication1
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        private UserService _userService = new UserService();

        // Session Keys
        private const string SessionUserEmailKey = "PasswordResetEmail";
        private const string SessionUserPhoneKey = "PasswordResetPhone";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) mvForgotPassword.ActiveViewIndex = 0;
            btnSendReset.Click += new EventHandler(btnSendReset_Click);
            btnResetPassword.Click += new EventHandler(btnResetPassword_Click);
            lnkResendCode.Click += new EventHandler(lnkResendCode_Click);
        }

        /// <summary>
        /// Formats a local South African phone number (0xx xxx xxxx) to E.164 (+27xx xxx xxxx).
        /// </summary>
        private string FormatPhoneNumber(string localNumber)
        {
            if (string.IsNullOrEmpty(localNumber))
            {
                return string.Empty;
            }
            // Remove any non-digit characters and trim spaces
            string digitsOnly = new string(localNumber.Where(char.IsDigit).ToArray());

            // Check if it starts with '0' (South African local format)
            if (digitsOnly.Length == 10 && digitsOnly.StartsWith("0"))
            {
                // Replace the leading '0' with '+27'
                return "+27" + digitsOnly.Substring(1);
            }

            // Return the number as is (e.g., if it's already +27...)
            return localNumber;
        }

        // --- STAGE 1: Send Code (btnSendReset_Click) ---
        protected void btnSendReset_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtEmail.Text.Trim();
            // Get user data including the local cellphone number
            User user = _userService.GetUserByEmailForReset(email);

            if (user != null)
            {
                // **FORMAT THE PHONE NUMBER FOR TWILIO**
                string formattedPhone = FormatPhoneNumber(user.CellphoneNumber);

                // 1. Store data in the Session
                Session[SessionUserEmailKey] = user.EmailAddress;
                Session[SessionUserPhoneKey] = formattedPhone;

                // 2. Start the verification via SMS
                bool verificationStarted = SmsService.StartVerification(formattedPhone);

                if (verificationStarted)
                {
                    lblEmailMessage.Text = $"✅ A reset code has been sent to your **phone number** ({user.CellphoneNumber}). It is valid for 5 minutes.";
                    lblEmailMessage.CssClass = "message success";

                    // Move to Step 2 view
                    mvForgotPassword.ActiveViewIndex = 1;
                }
                else
                {
                    lblEmailMessage.Text = "❌ Error sending the SMS code. Check your Twilio Auth Token and Account SID.";
                    lblEmailMessage.CssClass = "message error";
                }
            }
            else
            {
                lblEmailMessage.Text = "❌ No user found with that email address.";
                lblEmailMessage.CssClass = "message error";
            }
        }

        // --- STAGE 2: Validate Code & Reset Password (btnResetPassword_Click) ---
        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string enteredCode = txtResetCode.Text.Trim();
            string newPassword = txtNewPassword.Text;
            // Retrieve the E.164 formatted phone number from the session
            string userPhone = Session[SessionUserPhoneKey] as string;
            string userEmail = Session[SessionUserEmailKey] as string;

            // Check if user session data exists
            if (string.IsNullOrEmpty(userPhone) || string.IsNullOrEmpty(userEmail))
            {
                lblResetMessage.Text = "❌ Your session is invalid. Please start the process over.";
                lblResetMessage.CssClass = "message error";
                mvForgotPassword.ActiveViewIndex = 0;
                return;
            }

            // 1. Validate the code using Twilio Verify (using the phone number)
            bool codeApproved = SmsService.CheckVerification(userPhone, enteredCode);

            if (codeApproved)
            {
                // 2. Code is correct - find the user ID
                User userToUpdate = _userService.GetUserByEmailForReset(userEmail);

                if (userToUpdate != null)
                {
                    // 3. Update the password (Requires hashing!)
                    bool success = _userService.UpdateUserPassword(userToUpdate.UserID, newPassword);

                    if (success)
                    {
                        // 4. Clear Session and show success
                        Session.Clear();
                        mvForgotPassword.ActiveViewIndex = 2;
                    }
                    else
                    {
                        lblResetMessage.Text = "❌ An error occurred while updating the password.";
                        lblResetMessage.CssClass = "message error";
                    }
                }
            }
            else
            {
                // Twilio Check failed (incorrect code or expired)
                lblResetMessage.Text = "❌ Invalid or expired reset code. Please try again or resend the code.";
                lblResetMessage.CssClass = "message error";
            }
        }

        // --- STAGE 2: Resend Code (lnkResendCode_Click) ---
        protected void lnkResendCode_Click(object sender, EventArgs e)
        {
            string userPhone = Session[SessionUserPhoneKey] as string;

            if (string.IsNullOrEmpty(userPhone))
            {
                lblResetMessage.Text = "Session expired. Please start over.";
                lblResetMessage.CssClass = "message error";
                mvForgotPassword.ActiveViewIndex = 0;
                return;
            }

            // Re-send the code to the phone number
            bool verificationStarted = SmsService.StartVerification(userPhone);

            if (verificationStarted)
            {
                lblResetMessage.Text = "✅ A **new** code has been sent to your phone number.";
                lblResetMessage.CssClass = "message success";
                txtResetCode.Text = string.Empty;
            }
            else
            {
                lblResetMessage.Text = "❌ Could not send a new code. Please wait a moment and try again.";
                lblResetMessage.CssClass = "message error";
            }
        }
    }
}