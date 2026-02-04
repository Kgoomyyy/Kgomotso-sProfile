using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using WebApplication1.Models;
using WebApplication1.Services;

namespace WebApplication1
{
    public partial class ManageContent : System.Web.UI.Page
    {
        private ContentService _contentService = new ContentService();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Check if user is admin
                if (!IsUserAdmin())
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                LoadAllContent();
            }
        }

        protected void ddlSearch_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadAllContent();
        }


        private bool IsUserAdmin()
        {
            // Check if user is logged in and has admin role
            if (Session["UserID"] == null) return false;

            // Add your admin role check logic here
            return true; // Temporary - implement proper admin check
        }

        private void LoadAllContent()
        {
            try
            {
                List<ContentItem> content = _contentService.GetAllContent();

                

                // FILTER BY TYPE
                if (!string.IsNullOrEmpty(ddlSearchType.SelectedValue))
                {
                    string type = ddlSearchType.SelectedValue;
                    content = content.Where(c => c.ContentType == type).ToList();
                }

                // FILTER BY CATEGORY
                if (!string.IsNullOrEmpty(ddlSearchCategory.SelectedValue))
                {
                    string cat = ddlSearchCategory.SelectedValue;
                    content = content.Where(c => c.Category == cat).ToList();
                }

                gvContent.DataSource = content;
                gvContent.DataBind();
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading content: " + ex.Message, "alert-error");
            }
        }


        protected void btnAddContent_Click(object sender, EventArgs e)
        {
            // Clear form and show modal for adding new content
            ClearForm();
            hdnContentID.Value = "0";
            ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "showContentModal(false);", true);
        }

        protected void gvContent_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int contentId = Convert.ToInt32(e.CommandArgument);

            try
            {
                switch (e.CommandName)
                {
                    case "EditContent":
                        LoadContentForEdit(contentId);
                        ScriptManager.RegisterStartupScript(this, GetType(), "showModal", "showContentModal(true);", true);
                        break;

                    case "DeleteContent":
                        DeleteContent(contentId);
                        break;
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error processing request: " + ex.Message, "alert-error");
            }
        }

        protected void gvContent_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Additional row formatting if needed
            }
        }

        private void LoadContentForEdit(int contentId)
        {
            try
            {
                ContentItem content = _contentService.GetContentById(contentId);
                if (content != null)
                {
                    hdnContentID.Value = content.ContentID.ToString();
                    txtTitle.Text = content.Title;
                    txtContentText.Text = content.ContentText;
                    ddlContentType.SelectedValue = content.ContentType;
                    ddlCategory.SelectedValue = content.Category;
                    ddlPriority.SelectedValue = content.Priority;
                    ddlStatus.SelectedValue = content.IsPublished.ToString();
                    txtImageURL.Text = content.ImageURL ?? "";
                    txtTags.Text = content.Tags ?? "";

                    if (content.ExpiryDate.HasValue)
                    {
                        txtExpiryDate.Text = content.ExpiryDate.Value.ToString("yyyy-MM-dd");
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error loading content for editing: " + ex.Message, "alert-error");
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                int contentId = Convert.ToInt32(hdnContentID.Value);
                int userId = Convert.ToInt32(Session["UserID"]);

                ContentItem content = new ContentItem
                {
                    ContentID = contentId,
                    Title = txtTitle.Text.Trim(),
                    ContentText = txtContentText.Text.Trim(),
                    ContentType = ddlContentType.SelectedValue,
                    Category = ddlCategory.SelectedValue,
                    Priority = ddlPriority.SelectedValue,
                    IsPublished = Convert.ToBoolean(ddlStatus.SelectedValue),
                    ImageURL = string.IsNullOrEmpty(txtImageURL.Text.Trim()) ? null : txtImageURL.Text.Trim(),
                    Tags = string.IsNullOrEmpty(txtTags.Text.Trim()) ? null : txtTags.Text.Trim()
                };

                // Handle expiry date
                if (!string.IsNullOrEmpty(txtExpiryDate.Text))
                {
                    if (DateTime.TryParse(txtExpiryDate.Text, out DateTime expiryDate))
                    {
                        content.ExpiryDate = expiryDate;
                    }
                }

                bool success;
                string message;

                if (contentId == 0)
                {
                    // Insert new content
                    int newId = _contentService.InsertContent(content, userId);
                    success = newId > 0;
                    message = success ? "Content has been created successfully!" : "Failed to create content.";
                }
                else
                {
                    // Update existing content
                    success = _contentService.UpdateContent(content, userId);
                    message = success ? "Content has been updated successfully!" : "Failed to update content.";
                }

                if (success)
                {
                    ShowAlert(message, "alert-success");
                    LoadAllContent();
                    ClearForm();
                    ScriptManager.RegisterStartupScript(this, GetType(), "hideModal", "hideContentModal();", true);
                }
                else
                {
                    ShowAlert(message, "alert-error");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error saving content: " + ex.Message, "alert-error");
            }
        }

        private void DeleteContent(int contentId)
        {
            try
            {
                bool success = _contentService.DeleteContent(contentId);

                if (success)
                {
                    ShowAlert("Content has been deleted successfully!", "alert-success");
                    LoadAllContent();
                }
                else
                {
                    ShowAlert("Failed to delete content.", "alert-error");
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Error deleting content: " + ex.Message, "alert-error");
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            LoadAllContent();
        }

        private void ClearForm()
        {
            hdnContentID.Value = "0";
            txtTitle.Text = "";
            txtContentText.Text = "";
            txtImageURL.Text = "";
            txtTags.Text = "";
            txtExpiryDate.Text = "";
            ddlContentType.SelectedIndex = 0;
            ddlCategory.SelectedIndex = 0;
            ddlPriority.SelectedIndex = 1; // Default to "Normal"
            ddlStatus.SelectedIndex = 0; // Default to "Draft"
        }

        public static string TruncateText(string text, int maxLength)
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

            // Auto-hide alert after 5 seconds
            ScriptManager.RegisterStartupScript(this, GetType(), "hideAlert",
                "setTimeout(function() { var alert = document.querySelector('.alert'); if(alert) alert.style.display = 'none'; }, 5000);", true);
        }
    }
}