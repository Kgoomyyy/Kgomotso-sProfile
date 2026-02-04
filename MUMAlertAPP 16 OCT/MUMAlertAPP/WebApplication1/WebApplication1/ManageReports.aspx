<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="ManageReports.aspx.cs" Inherits="WebApplication1.WebForm15" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="reportsstyles.css?V3" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
  
    <div class="reports-container">
        
        <!-- Page Header -->
        <div class="page-header">
            <h1 class="page-title">Manage Community Chat Reports</h1>
            <p class="page-subtitle">Review and manage community chat reports from mothers</p>
        </div>

        <!-- Alert Messages -->
        <asp:Panel ID="pnlAlert" runat="server" Visible="false">
            <asp:Label ID="lblAlert" runat="server" />
        </asp:Panel>

        <!-- Filter Section -->
        <div class="filter-section">
            <div class="filter-grid">
                <div class="filter-group">
                    <asp:Label ID="lblStatus" runat="server" Text="Status:" AssociatedControlID="ddlStatus" />
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="filter-dropdown">
                        <asp:ListItem Value="">All Status</asp:ListItem>
                        <asp:ListItem Value="Pending">Pending Review</asp:ListItem>
                        <asp:ListItem Value="Reviewed">Reviewed</asp:ListItem>
                        <asp:ListItem Value="Dismissed">Dismissed</asp:ListItem>
                        <asp:ListItem Value="Escalated">Escalated</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <asp:Label ID="lblPriority" runat="server" Text="Priority:" AssociatedControlID="ddlPriority" />
                    <asp:DropDownList ID="ddlPriority" runat="server" CssClass="filter-dropdown">
                        <asp:ListItem Value="">All Priority</asp:ListItem>
                        <asp:ListItem Value="High">High</asp:ListItem>
                        <asp:ListItem Value="Medium">Medium</asp:ListItem>
                        <asp:ListItem Value="Low">Low</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <asp:Label ID="lblReportType" runat="server" Text="Report Type:" AssociatedControlID="ddlReportType" />
                    <asp:DropDownList ID="ddlReportType" runat="server" CssClass="filter-dropdown">
                        <asp:ListItem Value="">All Types</asp:ListItem>
                        <asp:ListItem Value="Inappropriate Content">Inappropriate Content</asp:ListItem>
                        <asp:ListItem Value="Spam">Spam</asp:ListItem>
                        <asp:ListItem Value="Harassment">Harassment</asp:ListItem>
                        <asp:ListItem Value="False Information">False Information</asp:ListItem>
                        <asp:ListItem Value="Hate Speech">Hate Speech</asp:ListItem>
                        <asp:ListItem Value="Personal Attack">Personal Attack</asp:ListItem>
                        <asp:ListItem Value="Other">Other</asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <asp:Label ID="lblSearch" runat="server" Text="Search:" AssociatedControlID="txtSearch" />
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-textbox" placeholder="Search reports..." />
                </div>

                <div class="filter-group">
                    <asp:Button ID="btnFilter" runat="server" Text="Filter Reports" CssClass="filter-btn" OnClick="btnFilter_Click" />
                </div>
            </div>
        </div>

        <!-- Statistics Cards -->
        <div class="stats-container">
            <div class="stat-card pending">
                <div class="stat-number pending">
                    <asp:Label ID="lblPendingCount" runat="server" Text="0" />
                </div>
                <div class="stat-label">Pending Review</div>
            </div>

            <div class="stat-card reviewed">
                <div class="stat-number reviewed">
                    <asp:Label ID="lblReviewedCount" runat="server" Text="0" />
                </div>
                <div class="stat-label">Reviewed</div>
            </div>

            <div class="stat-card dismissed">
                <div class="stat-number dismissed">
                    <asp:Label ID="lblDismissedCount" runat="server" Text="0" />
                </div>
                <div class="stat-label">Dismissed</div>
            </div>

            <div class="stat-card escalated">
                <div class="stat-number escalated">
                    <asp:Label ID="lblEscalatedCount" runat="server" Text="0" />
                </div>
                <div class="stat-label">Escalated</div>
            </div>
        </div>

        <!-- Reports Grid -->
        <div class="grid-scroll-container">
            <div class="grid-header">
                <span>Community Reports Management</span>
            </div>
           
            <asp:GridView ID="gvReports" runat="server" 
                CssClass="reports-gridview" 
                AutoGenerateColumns="False"
                DataKeyNames="ReportID"
                OnRowCommand="gvReports_RowCommand"
                OnRowDataBound="gvReports_RowDataBound"
                EmptyDataText="No reports found matching your criteria."
                AllowPaging="true" 
                PageSize="20"
                Width="100%"
                OnPageIndexChanging="gvReports_PageIndexChanging">
                
                <Columns>
                    <asp:BoundField DataField="ReportID" HeaderText="ID" SortExpression="ReportID" ItemStyle-Width="60px" />
                    
                    <asp:TemplateField HeaderText="Reporter" ItemStyle-Width="150px">
                        <ItemTemplate>
                            <div class="user-info">
                                <%# Eval("ReporterName") %>
                            </div>
                            <small class="date-text"><%# Eval("ReporterEmail") %></small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Reported User" ItemStyle-Width="150px">
                        <ItemTemplate>
                            <div class="user-info">
                                <%# Eval("ReportedUserName") %>
                            </div>
                            <small class="date-text"><%# Eval("ReportedUserEmail") %></small>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Message Content" ItemStyle-Width="200px">
                        <ItemTemplate>
                            <div class="message-content" title="<%# Eval("MessageContent") %>" onclick="showFullMessage('<%# Server.HtmlEncode(Eval("MessageContent").ToString()) %>')">
                                <%# TruncateText(Eval("MessageContent").ToString(), 50) %>

                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="ReportReason" HeaderText="Report Type" SortExpression="ReportReason" ItemStyle-Width="120px" />

                    <asp:TemplateField HeaderText="Priority" ItemStyle-Width="80px">
                        <ItemTemplate>
                            <span class='<%# "priority-" + Eval("Priority").ToString().ToLower() %>'>
                                <%# Eval("Priority") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Status" ItemStyle-Width="100px">
                        <ItemTemplate>
                            <span class='<%# "status-label status-" + Eval("Status").ToString().ToLower() %>'>
                                <%# Eval("Status") %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Report Date" ItemStyle-Width="130px">
                        <ItemTemplate>
                            <div class="date-text">
                                <%# Convert.ToDateTime(Eval("DateReported")).ToString("MMM dd, yyyy") %><br />
                                <small><%# Convert.ToDateTime(Eval("DateReported")).ToString("hh:mm tt") %></small>
                            </div>
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Actions" ItemStyle-Width="250px"> 

                        <ItemTemplate>
                            <asp:Button ID="btnView" runat="server" 
                                Text="View" 
                                CssClass="action-btn btn-view" 
                                CommandName="ViewReport" 
                                CommandArgument='<%# Eval("ReportID") %>' />

                            <asp:Button ID="btnTakeAction" runat="server" 
                                Text="Take Action" 
                                CssClass="action-btn btn-action" 
                                CommandName="TakeAction" 
                                CommandArgument='<%# Eval("ReportID") %>' 
                                Visible='<%# Eval("Status").ToString() == "Pending" %>' />

                            <asp:Button ID="btnDismiss" runat="server" 
                                Text="Dismiss" 
                                CssClass="action-btn btn-dismiss" 
                                CommandName="Dismiss" 
                                CommandArgument='<%# Eval("ReportID") %>' 
                                Visible='<%# Eval("Status").ToString() == "Pending" %>' 
                                OnClientClick="return confirm('Are you sure you want to dismiss this report?');" />

                            <asp:Button ID="btnEscalate" runat="server" 
                                Text="Escalate" 
                                CssClass="action-btn btn-escalate" 
                                CommandName="Escalate" 
                                CommandArgument='<%# Eval("ReportID") %>' 
                                Visible='<%# Eval("Status").ToString() != "Escalated" %>' 
                                OnClientClick="return confirm('Escalate this report to higher priority?');" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    
                </Columns>

                <EmptyDataTemplate>
                    <div class="no-data">
                        <div class="no-data-icon">📋</div>
                        <h3>No Reports Found</h3>
                        <p>There are no reports matching your current filter criteria.</p>
                    </div>
                </EmptyDataTemplate>

                <PagerSettings Mode="NumericFirstLast" FirstPageText="First" LastPageText="Last" PageButtonCount="10" />
                <PagerStyle CssClass="pagination" HorizontalAlign="Center" />
            </asp:GridView>
                
        </div>

        <!-- Report Detail Modal -->
        <div id="reportModal" class="modal-overlay">
            <div class="modal-content">
                <div class="modal-header">
                    <h3>Report Details</h3>
                    <button type="button" class="modal-close" onclick="hideModal()">&times;</button>
                </div>
                <div class="modal-body">
                    <asp:HiddenField ID="hdnSelectedReportID" runat="server" />
                    
                    <div class="detail-group">
                        <div class="detail-label">Report ID:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalReportID" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Reporter Information:</div>
                        <div class="detail-value">
                            <strong><asp:Label ID="lblModalReporterName" runat="server" /></strong><br />
                            <asp:Label ID="lblModalReporterEmail" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Reported User:</div>
                        <div class="detail-value">
                            <strong><asp:Label ID="lblModalReportedUserName" runat="server" /></strong><br />
                            <asp:Label ID="lblModalReportedUserEmail" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Message Content:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalMessageContent" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Report Reason:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalReportReason" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Report Description:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalReportDescription" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Current Status:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalStatus" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Priority:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalPriority" runat="server" />
                        </div>
                    </div>

                    <div class="detail-group">
                        <div class="detail-label">Date Reported:</div>
                        <div class="detail-value">
                            <asp:Label ID="lblModalDateReported" runat="server" />
                        </div>
                    </div>

                    <asp:Panel ID="pnlAdminNotes" runat="server">
                        <div class="detail-group">
                            <div class="detail-label">Admin Notes:</div>
                            <div class="detail-value">
                                <asp:Label ID="lblModalAdminNotes" runat="server" />
                            </div>
                        </div>
                    </asp:Panel>

                    <!-- Action Form -->
                    <asp:Panel ID="pnlActionForm" runat="server" CssClass="action-form">
                        <h4>Take Action</h4>
                        
                        <div class="form-group">
                            <label>Action Type:</label>
                            <asp:DropDownList ID="ddlActionType" runat="server" CssClass="form-control">
                                <asp:ListItem Value="">Select Action</asp:ListItem>
                                <asp:ListItem Value="Warning">Send Warning to User</asp:ListItem>
                                <asp:ListItem Value="Delete">Delete Message</asp:ListItem>
                                <asp:ListItem Value="Suspend">Suspend User</asp:ListItem>
                                <asp:ListItem Value="NoAction">No Action Required</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label>Admin Notes:</label>
                            <asp:TextBox ID="txtAdminNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" 
                                placeholder="Enter notes about your decision and action taken..." />
                        </div>

                        <div class="form-group">
                            <label>Alert Message to User (if applicable):</label>
                            <asp:TextBox ID="txtAlertMessage" runat="server" TextMode="MultiLine" Rows="4" CssClass="form-control" 
                                placeholder="Enter message to send to the reported user..." />
                        </div>

                        <div class="form-group">
                            <asp:Button ID="btnSaveAction" runat="server" Text="Save Action" CssClass="btn-modal btn-success" OnClick="btnSaveAction_Click" />
                            <asp:Button ID="btnMarkReviewed" runat="server" Text="Mark as Reviewed" CssClass="btn-modal btn-warning" OnClick="btnMarkReviewed_Click" />
                            <asp:Button ID="btnEscalateModal" runat="server" Text="Escalate" CssClass="btn-modal btn-danger" OnClick="btnEscalateModal_Click" />
                            <button type="button" class="btn-modal btn-secondary" onclick="hideModal()">Cancel</button>
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>

        <!-- Message Detail Modal -->
        <div id="messageModal" class="modal-overlay">
            <div class="modal-content">
                <div class="modal-header">
                    <h3>Full Message Content</h3>
                    <button type="button" class="modal-close" onclick="hideMessageModal()">&times;</button>
                </div>
                <div class="modal-body">
                    <div id="fullMessageContent" style="padding: 15px; background: #f8f9fa; border-radius: 8px; line-height: 1.6;">
                    </div>
                </div>
            </div>
        </div>
        
    </div>
    
    <script type="text/javascript">
        function showModal() {
            document.getElementById('reportModal').style.display = 'flex';
        }

        function hideModal() {
            document.getElementById('reportModal').style.display = 'none';
        }

        function showFullMessage(content) {
            document.getElementById('fullMessageContent').innerHTML = content;
            document.getElementById('messageModal').style.display = 'flex';
        }

        function hideMessageModal() {
            document.getElementById('messageModal').style.display = 'none';
        }

        // Auto-hide alerts after 5 seconds
        setTimeout(function() {
            var alert = document.querySelector('.alert');
            if (alert) {
                alert.style.display = 'none';
            }
        }, 5000);
    </script>
</asp:Content>