<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="ManageContent.aspx.cs" Inherits="WebApplication1.ManageContent" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<link href="ManageContentStyles.css?v3" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="content-manager">
        
        <!-- Header -->
        <div class="content-header">
            <h1 class="header-title">Content Management</h1>
            <p class="header-subtitle">Create, edit, and manage informational content for pregnant mothers</p>
        </div>

        <!-- Alert Messages -->
        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Label ID="lblAlert" runat="server" />
        </asp:Panel>

        <!-- Toolbar -->
        <div class="content-toolbar">
    <div class="toolbar-actions">
        <asp:Button ID="btnAddContent" runat="server" Text="Add New Content" 
            CssClass="btn-primary" OnClick="btnAddContent_Click" />
    </div>

    <div class="search-container">
       
        <asp:DropDownList ID="ddlSearchType" runat="server" CssClass="search-dropdown"
            AutoPostBack="true" OnSelectedIndexChanged="ddlSearch_SelectedIndexChanged">
            <asp:ListItem Value="">All Types</asp:ListItem>
            <asp:ListItem Value="HealthTip">Health Tip</asp:ListItem>
            <asp:ListItem Value="Announcement">Announcement</asp:ListItem>
            <asp:ListItem Value="Emergency">Emergency Info</asp:ListItem>
            <asp:ListItem Value="WeeklyTip">Weekly Tip</asp:ListItem>
            <asp:ListItem Value="General">General Information</asp:ListItem>
        </asp:DropDownList>

        <asp:DropDownList ID="ddlSearchCategory" runat="server" CssClass="search-dropdown"
            AutoPostBack="true" OnSelectedIndexChanged="ddlSearch_SelectedIndexChanged">
            <asp:ListItem Value="">All Categories</asp:ListItem>
            <asp:ListItem Value="FirstTrimester">First Trimester</asp:ListItem>
            <asp:ListItem Value="SecondTrimester">Second Trimester</asp:ListItem>
            <asp:ListItem Value="ThirdTrimester">Third Trimester</asp:ListItem>
        </asp:DropDownList>

        
    </div>



        <!-- Content List -->
        <div class="content-list-container">
            <div class="list-header">
                All Content Entries
            </div>
            
            <asp:GridView ID="gvContent" runat="server" 
                CssClass="content-table"
                AutoGenerateColumns="False"
                DataKeyNames="ContentID"
                OnRowCommand="gvContent_RowCommand"
                OnRowDataBound="gvContent_RowDataBound"
                EmptyDataText="No content entries found.">
                
                <Columns>
                    <asp:TemplateField HeaderText="Content Details">
                        <ItemTemplate>
                            <div class="content-title-cell">
                                <%# Eval("Title") %>
                            </div>
                            <div class="content-preview">
                               <%# WebApplication1.ManageContent.TruncateText(Eval("ContentText").ToString(), 100) %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Type">
                        <ItemTemplate>
                            <span class='<%# "type-badge type-" + Eval("ContentType").ToString().ToLower() %>'>
                                <%# Eval("ContentType") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="Category" HeaderText="Category" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span class='<%# "status-badge status-" + (Convert.ToBoolean(Eval("IsPublished")) ? "published" : "draft") %>'>
                                <%# Convert.ToBoolean(Eval("IsPublished")) ? "Published" : "Draft" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Created">
                        <ItemTemplate>
                            <div style="font-size: 13px; color: #666;">
                                <%# Convert.ToDateTime(Eval("CreatedDate")).ToString("MMM dd, yyyy") %>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <div class="action-buttons">
                                <asp:Button ID="btnEdit" runat="server" 
                                    Text="Edit" 
                                    CssClass="action-btn btn-edit" 
                                    CommandName="EditContent" 
                                    CommandArgument='<%# Eval("ContentID") %>' />

                                <asp:Button ID="btnDelete" runat="server" 
                                    Text="Delete" 
                                    CssClass="action-btn btn-delete" 
                                    CommandName="DeleteContent" 
                                    CommandArgument='<%# Eval("ContentID") %>' 
                                    OnClientClick="return confirm('Are you sure you want to delete this content?');" />
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>

                <EmptyDataTemplate>
                    <div class="no-content">
                        <div class="no-content-icon">📄</div>
                        <h3>No Content Found</h3>
                        <p>Start by creating your first piece of content for mothers.</p>
                    </div>
                </EmptyDataTemplate>
            </asp:GridView>
        </div>

        <!-- Content Form Modal -->
        <div id="contentModal" class="content-modal">
            <div class="modal-content">
                <div class="modal-header">
                    <h2 class="modal-title" id="modalTitle">Add New Content</h2>
                    <button type="button" class="modal-close" onclick="hideContentModal()">&times;</button>
                </div>

                <div class="modal-body">
                    <asp:HiddenField ID="hdnContentID" runat="server" Value="0" />
                    
                    <div class="form-group">
                        <label class="form-label">Title *</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" 
                            placeholder="Enter content title" MaxLength="200" />
                        <asp:RequiredFieldValidator ID="rfvTitle" runat="server" 
                            ControlToValidate="txtTitle" 
                            ErrorMessage="Title is required" 
                            ValidationGroup="ContentForm"
                            ForeColor="Red" Display="Dynamic" />
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Content Type *</label>
                            <asp:DropDownList ID="ddlContentType" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">Select Type</asp:ListItem>
                                <asp:ListItem Value="HealthTip">Health Tip</asp:ListItem>
                                <asp:ListItem Value="Announcement">Announcement</asp:ListItem>
                                <asp:ListItem Value="Emergency">Emergency Info</asp:ListItem>
                                <asp:ListItem Value="WeeklyTip">Weekly Tip</asp:ListItem>
                                <asp:ListItem Value="General">General Information</asp:ListItem>
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvContentType" runat="server" 
                                ControlToValidate="ddlContentType" 
                                ErrorMessage="Content type is required" 
                                ValidationGroup="ContentForm"
                                ForeColor="Red" Display="Dynamic" />
                        </div>

                        <div class="form-group">
                            <label class="form-label">Category *</label>
                            <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">Select Category</asp:ListItem>
                 
                                <asp:ListItem Value="FirstTrimester">First Trimester</asp:ListItem>
                                <asp:ListItem Value="SecondTrimester">Second Trimester</asp:ListItem>
                                <asp:ListItem Value="ThirdTrimester">Third Trimester</asp:ListItem>
                                
                            </asp:DropDownList>
                            <asp:RequiredFieldValidator ID="rfvCategory" runat="server" 
                                ControlToValidate="ddlCategory" 
                                ErrorMessage="Category is required" 
                                ValidationGroup="ContentForm"
                                ForeColor="Red" Display="Dynamic" />
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Priority</label>
                            <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control">
                                <asp:ListItem Value="High">High</asp:ListItem>
                                <asp:ListItem Value="Normal" Selected="True">Normal</asp:ListItem>
                                <asp:ListItem Value="Low">Low</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label class="form-label">Status</label>
                            <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-control">
                                <asp:ListItem Value="False" Selected="True">Draft</asp:ListItem>
                                <asp:ListItem Value="True">Published</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Content Text *</label>
                        <asp:TextBox ID="txtContentText" runat="server" TextMode="MultiLine" 
                            CssClass="form-control large" Rows="8"
                            placeholder="Enter the main content text..." />
                        <asp:RequiredFieldValidator ID="rfvContentText" runat="server" 
                            ControlToValidate="txtContentText" 
                            ErrorMessage="Content text is required" 
                            ValidationGroup="ContentForm"
                            ForeColor="Red" Display="Dynamic" />
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label class="form-label">Image URL</label>
                            <asp:TextBox ID="txtImageURL" runat="server" CssClass="form-control" 
                                placeholder="Enter image URL (optional)" />
                        </div>

                        <div class="form-group">
                            <label class="form-label">Tags</label>
                            <asp:TextBox ID="txtTags" runat="server" CssClass="form-control" 
                                placeholder="Enter tags separated by commas" />
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Expiry Date (Optional)</label>
                        <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control" 
                            TextMode="Date" />
                    </div>

                    <div class="form-buttons">
                        <asp:Button ID="btnSave" runat="server" Text="Save Content" 
                            CssClass="btn-save" OnClick="btnSave_Click" 
                            ValidationGroup="ContentForm" />
                        <button type="button" class="btn-cancel" onclick="hideContentModal()">Cancel</button>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function showContentModal(isEdit) {
            if (isEdit) {
                document.getElementById('modalTitle').innerText = 'Edit Content';
            } else {
                document.getElementById('modalTitle').innerText = 'Add New Content';
                // Clear form for new content
                clearContentForm();
            }
            document.getElementById('contentModal').style.display = 'flex';
        }

        function hideContentModal() {
            document.getElementById('contentModal').style.display = 'none';
            clearContentForm();
        }

        function clearContentForm() {
            document.getElementById('<%= hdnContentID.ClientID %>').value = '0';
            document.getElementById('<%= txtTitle.ClientID %>').value = '';
            document.getElementById('<%= txtContentText.ClientID %>').value = '';
            document.getElementById('<%= txtImageURL.ClientID %>').value = '';
            document.getElementById('<%= txtTags.ClientID %>').value = '';
            document.getElementById('<%= txtExpiryDate.ClientID %>').value = '';
            document.getElementById('<%= ddlContentType.ClientID %>').selectedIndex = 0;
            document.getElementById('<%= ddlCategory.ClientID %>').selectedIndex = 0;
            document.getElementById('<%= ddlPriority.ClientID %>').selectedIndex = 1;
            document.getElementById('<%= ddlStatus.ClientID %>').selectedIndex = 0;
        }

        // Auto-hide alerts
        setTimeout(function() {
            var alert = document.querySelector('.alert');
            if (alert) {
                alert.style.display = 'none';
            }
        }, 5000);
    </script>
</asp:Content>