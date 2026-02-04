using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class WebForm15 : System.Web.UI.Page
    {
        private ReportService _reportService = new ReportService();
        private CommunityChatService _chatService = new CommunityChatService();
        private UserService _userService = new UserService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is admin
                if (!IsUserAdmin())
                {
                    //Response.Redirect("~/Login.aspx");
                    //return;
                }

                LoadReports();
                LoadStatistics();
            }
        }

        private bool IsUserAdmin()
        {
            // Check if user is logged in and has admin role
            if (Session["UserID"] == null) return false;

            // Add your admin role check logic here
            // For example, check if user has admin role in database
            return true; // Temporary - implement proper admin check
        }

        private void LoadReports()
        {
            try
            {
                string status = string.IsNullOrEmpty(ddlStatus.SelectedValue) ? null : ddlStatus.SelectedValue;
                string priority = string.IsNullOrEmpty(ddlPriority.SelectedValue) ? null : ddlPriority.SelectedValue;
                string reportType = string.IsNullOrEmpty(ddlReportType.SelectedValue) ? null : ddlReportType.SelectedValue;
                string searchText = string.IsNullOrEmpty(txtSearch.Text.Trim()) ? null : txtSearch.Text.Trim();

                List<ReportDetails> reports = _reportService.GetReportsWithFilters(status, priority, reportType, searchText);

                if (reports.Count > 0)
                {
                    gvReports.DataSource = reports;
                    gvReports.DataBind();
                }
                else
                {
                    gvReports.DataSource = new List<ReportDetails>();
                    gvReports.DataBind();
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading reports: " + ex.Message, "alert-error");
            }
        }

        private void LoadStatistics()
        {
            try
            {
                var stats = _reportService.GetReportStatistics();
                lblPendingCount.Text = stats.PendingCount.ToString();
                lblReviewedCount.Text = stats.ReviewedCount.ToString();
                lblDismissedCount.Text = stats.DismissedCount.ToString();
                lblEscalatedCount.Text = stats.EscalatedCount.ToString();
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading statistics: " + ex.Message, "alert-error");
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            LoadReports();
            LoadStatistics();
        }

        protected void gvReports_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int reportId = Convert.ToInt32(e.CommandArgument);
            int adminUserId = Convert.ToInt32(Session["UserID"]);

            try
            {
                switch (e.CommandName)
                {
                    case "ViewReport":
                        LoadReportDetails(reportId);
                        ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "showModal();", true);
                        break;

                    case "TakeAction":
                        LoadReportDetails(reportId);
                        pnlActionForm.Visible = true;
                        ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "showModal();", true);
                        break;

                    case "Dismiss":
                        _reportService.UpdateReportStatus(reportId, "Dismissed", adminUserId, "Report dismissed by administrator", "No action required");
                        ShowAlert("Report has been dismissed successfully.", "alert-success");
                        LoadReports();
                        LoadStatistics();
                        break;

                    case "Escalate":
                        _reportService.UpdateReportStatus(reportId, "Escalated", adminUserId, "Report escalated for further review", "Escalated to senior management");
                        ShowAlert("Report has been escalated successfully.", "alert-success");
                        LoadReports();
                        LoadStatistics();
                        break;
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error processing request: " + ex.Message, "alert-error");
            }
        }

        protected void gvReports_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Additional row formatting can be done here if needed
            }
        }

        protected void gvReports_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            gvReports.PageIndex = e.NewPageIndex;
            LoadReports();
        }

        private void LoadReportDetails(int reportId)
        {
            try
            {
                ReportDetails report = _reportService.GetReportById(reportId);
                if (report != null)
                {
                    hdnSelectedReportID.Value = report.ReportID.ToString();
                    lblModalReportID.Text = report.ReportID.ToString();
                    lblModalReporterName.Text = report.ReporterName;
                    lblModalReporterEmail.Text = report.ReporterEmail;
                    lblModalReportedUserName.Text = report.ReportedUserName;
                    lblModalReportedUserEmail.Text = report.ReportedUserEmail;
                    lblModalMessageContent.Text = report.MessageContent;
                    lblModalReportReason.Text = report.ReportReason;
                    lblModalReportDescription.Text = string.IsNullOrEmpty(report.ReportDescription) ? "No additional description provided" : report.ReportDescription;
                    lblModalStatus.Text = report.Status;
                    lblModalPriority.Text = report.Priority;
                    lblModalDateReported.Text = report.DateReported.ToString("MMMM dd, yyyy 'at' h:mm tt");

                    if (!string.IsNullOrEmpty(report.AdminNotes))
                    {
                        lblModalAdminNotes.Text = report.AdminNotes;
                        pnlAdminNotes.Visible = true;
                    }
                    else
                    {
                        pnlAdminNotes.Visible = false;
                    }

                    // Show action form only for pending reports
                    pnlActionForm.Visible = report.Status == "Pending";
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading report details: " + ex.Message, "alert-error");
            }
        }

        protected void btnSaveAction_Click(object sender, EventArgs e)
        {
            try
            {
                int reportId = Convert.ToInt32(hdnSelectedReportID.Value);
                int adminUserId = Convert.ToInt32(Session["UserID"]);
                string actionType = ddlActionType.SelectedValue;
                string adminNotes = txtAdminNotes.Text.Trim();
                string alertMessage = txtAlertMessage.Text.Trim();

                if (string.IsNullOrEmpty(actionType))
                {
                    ShowAlert("Please select an action type.", "alert-error");
                    return;
                }

                // Get report details to get the reported user ID
                ReportDetails report = _reportService.GetReportById(reportId);
                if (report == null)
                {
                    ShowAlert("Report not found.", "alert-error");
                    return;
                }

                // Update report status based on action
                string newStatus = "Reviewed";
                string actionDescription = "";

                switch (actionType)
                {
                    case "Warning":
                        actionDescription = "Warning sent to user";
                        if (!string.IsNullOrEmpty(alertMessage))
                        {
                            _reportService.SendUserAlert(report.ReportedUserID, "Warning",
                                "Community Guidelines Warning", alertMessage, adminUserId, reportId);
                        }
                        break;

                    case "Delete":
                        actionDescription = "Message deleted";
                        _reportService.DeleteMessage(report.CommunityChatID, adminUserId, "Inappropriate content reported");
                        if (!string.IsNullOrEmpty(alertMessage))
                        {
                            _reportService.SendUserAlert(report.ReportedUserID, "Content Removal",
                                "Your message has been removed", alertMessage, adminUserId, reportId);
                        }
                        break;

                    case "Suspend":
                        actionDescription = "User suspended";
                        // Implement user suspension logic here
                        if (!string.IsNullOrEmpty(alertMessage))
                        {
                            _reportService.SendUserAlert(report.ReportedUserID, "Account Suspension",
                                "Your account has been suspended", alertMessage, adminUserId, reportId);
                        }
                        break;

                    case "NoAction":
                        actionDescription = "No action required";
                        break;
                }

                // Update the report
                _reportService.UpdateReportStatus(reportId, newStatus, adminUserId, adminNotes, actionDescription);

                ShowAlert("Action has been saved successfully.", "alert-success");
                LoadReports();
                LoadStatistics();

                // Clear form
                ddlActionType.SelectedIndex = 0;
                txtAdminNotes.Text = "";
                txtAlertMessage.Text = "";

                ScriptManager.RegisterStartupScript(this, GetType(), "hideModal", "hideModal();", true);
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving action: " + ex.Message, "alert-error");
            }
        }

        protected void btnMarkReviewed_Click(object sender, EventArgs e)
        {
            try
            {
                int reportId = Convert.ToInt32(hdnSelectedReportID.Value);
                int adminUserId = Convert.ToInt32(Session["UserID"]);
                string adminNotes = txtAdminNotes.Text.Trim();

                _reportService.UpdateReportStatus(reportId, "Reviewed", adminUserId, adminNotes, "Reviewed - no further action required");

                ShowAlert("Report has been marked as reviewed.", "alert-success");
                LoadReports();
                LoadStatistics();

                txtAdminNotes.Text = "";
                ScriptManager.RegisterStartupScript(this, GetType(), "hideModal", "hideModal();", true);
            }
            catch (Exception ex)
            {
                ShowAlert("Error marking report as reviewed: " + ex.Message, "alert-error");
            }
        }

        protected void btnEscalateModal_Click(object sender, EventArgs e)
        {
            try
            {
                int reportId = Convert.ToInt32(hdnSelectedReportID.Value);
                int adminUserId = Convert.ToInt32(Session["UserID"]);
                string adminNotes = txtAdminNotes.Text.Trim();

                _reportService.UpdateReportStatus(reportId, "Escalated", adminUserId, adminNotes, "Escalated for senior management review");

                ShowAlert("Report has been escalated successfully.", "alert-success");
                LoadReports();
                LoadStatistics();

                txtAdminNotes.Text = "";
                ScriptManager.RegisterStartupScript(this, GetType(), "hideModal", "hideModal();", true);
            }
            catch (Exception ex)
            {
                ShowAlert("Error escalating report: " + ex.Message, "alert-error");
            }
        }

        // Helper method for ASPX page to truncate text
        protected string TruncateText(string text, int maxLength)
        {
            if (string.IsNullOrEmpty(text))
                return "";

            if (text.Length <= maxLength)
                return text;

            return text.Substring(0, maxLength) + "...";
        }

        private void ShowAlert(string message, string cssClass)
        {
            lblAlert.Text = $"<div class='alert {cssClass}'>{message}</div>";
            lblAlert.CssClass = cssClass;
            pnlAlert.Visible = true;

            // Hide alert after 5 seconds
            ScriptManager.RegisterStartupScript(this, GetType(), "hideAlert",
                "setTimeout(function() { var alert = document.querySelector('.alert'); if(alert) alert.style.display = 'none'; }, 5000);", true);
        }

        public static string TruncateTexts(string text, int maxLength)
        {
            if (string.IsNullOrEmpty(text))
                return "";

            if (text.Length <= maxLength)
                return text;

            return text.Substring(0, maxLength) + "...";
        }

    }
}