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
    public partial class WebForm9 : System.Web.UI.Page
    {
        UserService _userService = new UserService();
        CommunityChatService _chatService = new CommunityChatService();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMessages();
                LoadUserInfo();
            }
        }

        private void LoadUserInfo()
        {
            
            if (Session["UserID"] != null)
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                User user = _userService.GetUserById(userId);
                lblUserName.Text = "Welcome, " + user.FirstName;
            }
        }

        private void LoadMessages()
        {
            List<CommunityChatMessage> messages = _chatService.GetRecentMessages(50);
            if (messages.Count > 0)
            {
                rptMessages.DataSource = messages;
                rptMessages.DataBind();
                pnlNoMessages.Visible = false;
            }
            else
            {
                pnlNoMessages.Visible = true;
            }
        }

        protected override void Render(HtmlTextWriter writer)
        {
            ClientScript.RegisterForEventValidation(btnLoadMore.UniqueID, "refresh");
            base.Render(writer);
        }

        protected void btnPost_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                CommunityChatMessage msg = new CommunityChatMessage()
                {
                    UserID = userId,
                    MessageText = txtMessage.Text.Trim(),
                    Category = ddlCategory.SelectedValue,
                    IsAnonymous = chkAnonymous.Checked,
                    DatePosted = DateTime.Now
                };

                bool success = _chatService.PostMessage(msg);
                if (success)
                {
                    txtMessage.Text = string.Empty;
                    LoadMessages();
                }
            }
        }

        protected void rptMessages_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int messageId = Convert.ToInt32(e.CommandArgument);

            switch (e.CommandName)
            {
                case "Heart":
                    _chatService.AddHeart(messageId);
                    break;

                case "SendReply":
                    TextBox txtReply = (TextBox)e.Item.FindControl("txtReply");
                    if (txtReply != null && !string.IsNullOrWhiteSpace(txtReply.Text))
                    {
                        int userId = Convert.ToInt32(Session["UserID"]);
                        _chatService.AddReply(messageId, userId, txtReply.Text.Trim());
                    }
                    break;

                case "Report":
                    int reportingUserId = Convert.ToInt32(Session["UserID"]);
                    _chatService.ReportMessage(messageId, reportingUserId);
                    break;
            }

            LoadMessages();
        }

        public List<CommunityChatReply> GetReplies(object chatId)
        {
            int messageId = Convert.ToInt32(chatId);
            return _chatService.GetReplies(messageId);
        }
    }
}