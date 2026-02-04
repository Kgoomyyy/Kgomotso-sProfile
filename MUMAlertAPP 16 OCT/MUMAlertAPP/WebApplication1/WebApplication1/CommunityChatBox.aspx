<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="CommunityChatBox.aspx.cs" Inherits="WebApplication1.WebForm9" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="CommunityChatBoxStyles.css" rel="stylesheet" />
    <link href="UserDashStyles.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
<div class="chat-container">

    <!-- Header Section -->
    <div class="chat-header">
        <div class="header-content">
            <div class="header-icon">
                <i class="fas fa-users"></i>
            </div>
            <div class="header-text">
                <h1>Mother's Community</h1>
                <p>Share your journey, support each other, and connect with fellow mothers</p>
            </div>
        </div>
    </div>

    <!-- Community Guidelines Banner -->
    <div class="guidelines-banner">
        <div class="guidelines-content">
            <i class="fas fa-heart"></i>
            <span>Community Guidelines: Be kind, supportive, and respectful. Share experiences to help others. No medical advice - consult healthcare professionals for medical concerns.</span>
            <asp:LinkButton ID="lnkGuidelines" runat="server" CssClass="guidelines-link" OnClientClick="showGuidelines(); return false;">
                View Full Guidelines
            </asp:LinkButton>
        </div>
    </div>

    <!-- Message Input Section -->
    <div class="message-input-section">
        <div class="input-header">
            <div class="user-avatar">
                <i class="fas fa-user-circle"></i>
            </div>
            <div class="user-info">
                <asp:Label ID="lblUserName" runat="server" Text="Welcome," CssClass="user-name" />
                <span class="user-role">Community Member</span>
            </div>
        </div>

        <div class="message-composer">
            <div class="composer-tabs">
                <button type="button" class="tab-button active" onclick="switchTab('experience')">
                    <i class="fas fa-calendar-check"></i>
                    Share Experience
                </button>
                <button type="button" class="tab-button" onclick="switchTab('question')">
                    <i class="fas fa-question-circle"></i>
                    Ask Question
                </button>
                <button type="button" class="tab-button" onclick="switchTab('support')">
                    <i class="fas fa-hands-helping"></i>
                    Offer Support
                </button>
            </div>

            <div class="message-form">
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="category-select">
                    <asp:ListItem Value="general" Text="General Discussion" />
                    <asp:ListItem Value="first_trimester" Text="First Trimester" />
                    <asp:ListItem Value="second_trimester" Text="Second Trimester" />
                    <asp:ListItem Value="third_trimester" Text="Third Trimester" />
                    <asp:ListItem Value="postpartum" Text="Postpartum Experience" />
                    <asp:ListItem Value="tips" Text="Tips & Advice" />
                    <asp:ListItem Value="support" Text="Emotional Support" />
                    <asp:ListItem Value="celebration" Text="Milestones & Celebrations" />
                </asp:DropDownList>

                <div class="message-input-wrapper">
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" CssClass="message-input" 
                        placeholder="Share your thoughts, experiences, or ask a question. Remember to be kind and supportive to fellow mothers..." 
                        MaxLength="1000" />
                    <div class="input-tools">
                        <div class="character-count">
                            <span id="charCount">0</span>/1000
                        </div>
                        <div class="message-actions">
                            <button type="button" class="tool-button" onclick="insertEmoji('❤️')" title="Add heart">
                                <i class="fas fa-heart"></i>
                            </button>
                            <button type="button" class="tool-button" onclick="insertEmoji('🤱')" title="Add baby">
                                <i class="fas fa-baby"></i>
                            </button>
                            <button type="button" class="tool-button" onclick="insertEmoji('🙏')" title="Add prayer hands">
                                <i class="fas fa-praying-hands"></i>
                            </button>
                        </div>
                    </div>
                </div>

                <div class="post-options">
                    <asp:CheckBox ID="chkAnonymous" runat="server" Text="Post anonymously" CssClass="anonymous-checkbox" />
                    <asp:Button ID="btnPost" runat="server" Text="Share with Community" CssClass="post-button" 
                         OnClientClick="return validateMessage();" OnClick="btnPost_Click"/>
                </div>
            </div>
        </div>
    </div>

    <!-- Filter and Sort Section -->
    <div class="filter-section">
        <div class="filter-controls">
            <div class="filter-group">
                <label>Filter by:</label>
                <asp:DropDownList ID="ddlFilter" runat="server" CssClass="filter-select" AutoPostBack="true">
                    <asp:ListItem Value="all" Text="All Posts" />
                    <asp:ListItem Value="today" Text="Today" />
                    <asp:ListItem Value="week" Text="This Week" />
                    <asp:ListItem Value="first_trimester" Text="First Trimester" />
                    <asp:ListItem Value="second_trimester" Text="Second Trimester" />
                    <asp:ListItem Value="third_trimester" Text="Third Trimester" />
                    <asp:ListItem Value="postpartum" Text="Postpartum" />
                </asp:DropDownList>
            </div>
            <div class="filter-group">
                <label>Sort by:</label>
                <asp:DropDownList ID="ddlSort" runat="server" CssClass="filter-select" AutoPostBack="true">
                    <asp:ListItem Value="newest" Text="Newest First" />
                    <asp:ListItem Value="oldest" Text="Oldest First" />
                    <asp:ListItem Value="most_replies" Text="Most Replies" />
                    <asp:ListItem Value="most_hearts" Text="Most Hearts" />
                </asp:DropDownList>
            </div>
        </div>
    </div>

    <!-- Messages Display Section -->
    <div class="messages-container">
        <asp:Repeater ID="rptMessages" runat="server" OnItemCommand="rptMessages_ItemCommand">
            <ItemTemplate>
                <div class="message-card" data-category='<%# Eval("Category") %>'>
                    <div class="message-header">
                        <div class="message-user">
                            <div class="user-avatar">
                                <i class="fas fa-user-circle"></i>
                            </div>
                            <div class="user-details">
                                <span class="user-name"><%# Eval("IsAnonymous").ToString() == "True" ? "Anonymous Mother" : Eval("UserName") %></span>
                                <span class="message-time"><%# Eval("DatePosted", "{0:MMM dd, yyyy 'at' h:mm tt}") %></span>
                            </div>
                        </div>
                        <div class="message-category">
                            <span class="category-tag category-<%# Eval("Category") %>"></span>
                        </div>
                    </div>

                    <div class="message-content">
                        <p><%# Server.HtmlEncode(Eval("MessageText").ToString()) %></p>
                    </div>

                    <div class="message-actions">
                        <asp:LinkButton ID="lnkHeart" runat="server" CssClass="action-button heart-button"
                            CommandName="Heart" CommandArgument='<%# Eval("CommunityChatID") %>'>
                            <i class="fas fa-heart"></i>
                            <span><%# Eval("HeartCount") %></span>
                        </asp:LinkButton>

                        <asp:LinkButton ID="lnkReply" runat="server" CssClass="action-button reply-button" 
                            CommandName="Reply" CommandArgument='<%# Eval("CommunityChatID") %>'
                            OnClientClick='<%# "showReplyForm(" + Eval("CommunityChatID") + "); return false;" %>'>
                            <i class="fas fa-reply"></i>
                            <span>Reply</span>
                        </asp:LinkButton>

                        <asp:LinkButton ID="lnkReport" runat="server" CssClass="action-button report-button" 
                            CommandName="Report" CommandArgument='<%# Eval("CommunityChatID") %>'
                            OnClientClick="return confirm('Report this message as inappropriate?');">
                            <i class="fas fa-flag"></i>
                            <span>Report</span>
                        </asp:LinkButton>
                    </div>

                    <!-- Replies Section -->
                    <div class="replies-section" id="replies_<%# Eval("CommunityChatID") %>">
                    
                    <asp:Repeater ID="rptReplies" runat="server" DataSource='<%# GetReplies(Eval("CommunityChatID")) %>'>
                            <ItemTemplate>
                                <div class="reply-card">
                                    <span class="reply-user"><%# Eval("UserName") %></span>
                                    <span class="reply-time"><%# Eval("DatePosted", "{0:MMM dd, yyyy h:mm tt}") %></span>
                                    <p class="reply-text"><%# Eval("ReplyText") %></p>
                                </div>
                            </ItemTemplate>
                    </asp:Repeater>

                        </div>
                     

                    <!-- Reply Form (Initially Hidden) -->
                    <div class="reply-form" id="replyForm_<%# Eval("CommunityChatID") %>" style="display: none;">
                        <div class="reply-input-wrapper">
                            <asp:TextBox ID="txtReply" runat="server" TextMode="MultiLine" CssClass="reply-input" 
                                placeholder="Share your supportive response..." MaxLength="500" />
                            <div class="reply-actions">
                                <button type="button" class="btn-secondary" onclick="hideReplyForm(<%# Eval("CommunityChatID") %>)">
                                    Cancel
                                </button>
                                <asp:Button ID="btnSendReply" runat="server" Text="Send Reply" CssClass="btn-primary" 
                                    CommandName="SendReply" CommandArgument='<%# Eval("CommunityChatID") %>' />
                            </div>
                        </div>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoMessages" runat="server" CssClass="no-messages-panel" Visible="false">
            <div class="no-messages-content">
                <i class="fas fa-comments"></i>
                <h3>Start the Conversation</h3>
                <p>Be the first to share your experience and connect with fellow mothers in our supportive community.</p>
            </div>
        </asp:Panel>
    </div>

    <!-- Load More Button -->
    <div class="load-more-section">
        <asp:Button ID="btnLoadMore" runat="server" Text="Load More Messages" CssClass="load-more-button" Visible="false" />
    </div>
</div>

<!-- Community Guidelines Modal -->
<div id="guidelinesModal" class="modal-overlay">
    <div class="modal-content">
        <div class="modal-header">
            <h3><i class="fas fa-heart"></i> Community Guidelines</h3>
            <button type="button" onclick="hideGuidelines()" class="modal-close">&times;</button>
        </div>
        <div class="modal-body">
            <div class="guideline-item">
                <i class="fas fa-heart"></i>
                <div>
                    <h4>Be Kind and Supportive</h4>
                    <p>Every mother's journey is unique. Offer encouragement and understanding.</p>
                </div>
            </div>
            <div class="guideline-item">
                <i class="fas fa-user-md"></i>
                <div>
                    <h4>No Medical Advice</h4>
                    <p>Share experiences, not medical advice. Always consult healthcare professionals for medical concerns.</p>
                </div>
            </div>
            <div class="guideline-item">
                <i class="fas fa-shield-alt"></i>
                <div>
                    <h4>Respect Privacy</h4>
                    <p>Don't share personal information. Use the anonymous option when needed.</p>
                </div>
            </div>
            <div class="guideline-item">
                <i class="fas fa-ban"></i>
                <div>
                    <h4>No Harmful Content</h4>
                    <p>Harassment, discrimination, or inappropriate content will be removed and may result in account suspension.</p>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- JavaScript Section -->
<script>
    // Character count
    document.addEventListener('DOMContentLoaded', function() {
        const messageInput = document.getElementById('<%= txtMessage.ClientID %>');
        const charCount = document.getElementById('charCount');
        if (messageInput) {
            messageInput.addEventListener('input', function() {
                const count = this.value.length;
                charCount.textContent = count;
                charCount.style.color = count > 900 ? '#e91e63' : count > 800 ? '#ff9800' : '#666';
            });
        }
    });

    // Emoji insertion
    function insertEmoji(emoji) {
        const messageInput = document.getElementById('<%= txtMessage.ClientID %>');
        const cursorPos = messageInput.selectionStart;
        const textBefore = messageInput.value.substring(0, cursorPos);
        const textAfter = messageInput.value.substring(cursorPos);
        messageInput.value = textBefore + emoji + textAfter;
        messageInput.focus();
        messageInput.setSelectionRange(cursorPos + emoji.length, cursorPos + emoji.length);
        messageInput.dispatchEvent(new Event('input'));
    }

    // Tab switching
    function switchTab(tab) {
        const buttons = document.querySelectorAll('.tab-button');
        const messageInput = document.getElementById('<%= txtMessage.ClientID %>');
        buttons.forEach(btn => btn.classList.remove('active'));
        event.target.closest('.tab-button').classList.add('active');
        switch(tab) {
            case 'experience':
                messageInput.placeholder = 'Share your pregnancy journey, what you learned, or experiences that might help other mothers...';
                break;
            case 'question':
                messageInput.placeholder = 'Ask a question about pregnancy, parenting, or seek advice from the community...';
                break;
            case 'support':
                messageInput.placeholder = 'Offer encouragement, share resources, or provide emotional support to fellow mothers...';
                break;
        }
    }

    // Guidelines modal
    function showGuidelines() { document.getElementById('guidelinesModal').style.display = 'flex'; }
    function hideGuidelines() { document.getElementById('guidelinesModal').style.display = 'none'; }

    // Message validation
    function validateMessage() {
        const messageInput = document.getElementById('<%= txtMessage.ClientID %>');
        const message = messageInput.value.trim();
        if (message.length < 10) { alert('Please share a more detailed message (at least 10 characters).'); return false; }
        if (message.length > 1000) { alert('Message is too long. Keep under 1000 characters.'); return false; }
        return true;
    }

    // Reply form
    function showReplyForm(id) { document.getElementById('replyForm_' + id).style.display = 'block'; }
    function hideReplyForm(id) { document.getElementById('replyForm_' + id).style.display = 'none'; }
</script>
</asp:Content>
