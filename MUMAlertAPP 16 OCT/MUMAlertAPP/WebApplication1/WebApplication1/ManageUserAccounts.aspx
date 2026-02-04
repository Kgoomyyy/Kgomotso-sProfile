<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="ManageUserAccounts.aspx.cs" Inherits="WebApplication1.WebForm6" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="AdminStyle.css" rel="stylesheet" />
    <link href="masterstylesheet.css" rel="stylesheet" />
    <link href="Admindashboardstyle.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="main-content">
        <div class="admin-overview-section">
            <!-- Page Header -->
            <div class="content-header">
                <div class="header-wrapper">
                    <div class="header-left">
                        <h1 class="page-title">
                            <i class="fas fa-shield-alt"></i> 
                            <asp:Label ID="lblPageTitle" runat="server" Text="Admin Dashboard"></asp:Label>
                        </h1>
                        <p class="page-subtitle">
                            <asp:Label ID="lblPageSubtitle" runat="server" Text="Administrative control panel for MumAlert system"></asp:Label>
                        </p>
                    </div>
                    <div class="header-right">
                        <div class="admin-badge-header">
                            <i class="fas fa-crown"></i> 
                            <asp:Label ID="lblAdminRole" runat="server" Text="Administrator"></asp:Label>
                        </div>
                        <div class="last-login">
                            Last login: <asp:Label ID="lblLastLogin" runat="server" Text="Today, 09:15 AM"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Admin Dashboard Statistics -->
            <div class="stats-grid">
                <!-- Total Users Card -->
                <div class="stat-card users-card">
                    <div class="stat-header">
                        <i class="fas fa-users stat-icon"></i>
                        <div class="stat-info">
                            <asp:Label ID="lblTotalUsers" runat="server" Text="1,247" CssClass="stat-value"></asp:Label>
                            <div class="stat-label">Total Users</div>
                        </div>
                    </div>
                    <div class="stat-footer">
                        <i class="fas fa-arrow-up"></i> 
                        <asp:Label ID="lblNewUsersWeek" runat="server" Text="+12 new users this week"></asp:Label>
                    </div>
                    <asp:HyperLink ID="hlManageUsers" runat="server" NavigateUrl="ManageAccounts.aspx" CssClass="btn-admin btn-green">
                        <i class="fas fa-users-cog"></i>
                        Manage Users
                    </asp:HyperLink>
                </div>
                
                <!-- Appointments Card -->
                <div class="stat-card appointments-card">
                    <div class="stat-header">
                        <i class="fas fa-calendar-check stat-icon"></i>
                        <div class="stat-info">
                            <asp:Label ID="lblTotalAppointments" runat="server" Text="856" CssClass="stat-value"></asp:Label>
                            <div class="stat-label">Appointments</div>
                        </div>
                    </div>
                    <div class="stat-footer">
                        <i class="fas fa-arrow-up"></i> 
                        <asp:Label ID="lblTodayAppointments" runat="server" Text="89 scheduled today"></asp:Label>
                    </div>
                    <asp:HyperLink ID="hlViewCalendar" runat="server" NavigateUrl="#" CssClass="btn-admin btn-blue">
                        <i class="fas fa-calendar-alt"></i>
                        View Calendar
                    </asp:HyperLink>
                </div>
                
                <!-- Content Updates Card -->
                <div class="stat-card content-card">
                    <div class="stat-header">
                        <i class="fas fa-edit stat-icon"></i>
                        <div class="stat-info">
                            <asp:Label ID="lblContentUpdates" runat="server" Text="24" CssClass="stat-value"></asp:Label>
                            <div class="stat-label">Content Updates</div>
                        </div>
                    </div>
                    <div class="stat-footer">
                        <i class="fas fa-clock"></i> 
                        <asp:Label ID="lblPendingUpdates" runat="server" Text="3 pending approval"></asp:Label>
                    </div>
                    <asp:HyperLink ID="hlUpdateContent" runat="server" NavigateUrl="UpdateContent.aspx" CssClass="btn-admin btn-orange">
                        <i class="fas fa-edit"></i>
                        Update Content
                    </asp:HyperLink>
                </div>
            </div>

            <!-- Recent Activity Section -->
            <div class="activity-section">
                <h3 class="activity-title">
                    <i class="fas fa-history"></i> 
                    <asp:Label ID="lblActivityTitle" runat="server" Text="Recent System Activity"></asp:Label>
                </h3>
                
                <asp:Repeater ID="rptRecentActivity" runat="server">
                    <ItemTemplate>
                        <div class="activity-item" style="background: <%# Eval("BackgroundColor") %>;">
                            <div class="activity-icon" style="background: <%# Eval("IconBackground") %>;">
                                <i class="<%# Eval("IconClass") %>"></i>
                            </div>
                            <div class="activity-content">
                                <div class="activity-title"><%# Eval("Title") %></div>
                                <div class="activity-description"><%# Eval("Description") %></div>
                            </div>
                            <div class="activity-time"><%# Eval("TimeAgo") %></div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <!-- Static activity items for demonstration -->
                <div class="activity-item new-user-activity">
                    <div class="activity-icon">
                        <i class="fas fa-user-plus"></i>
                    </div>
                    <div class="activity-content">
                        <div class="activity-title">New user registration</div>
                        <div class="activity-description">Sarah Johnson joined from Polokwane, Limpopo</div>
                    </div>
                    <div class="activity-time">2 minutes ago</div>
                </div>

                <div class="activity-item appointment-activity">
                    <div class="activity-icon">
                        <i class="fas fa-calendar-plus"></i>
                    </div>
                    <div class="activity-content">
                        <div class="activity-title">Appointment scheduled</div>
                        <div class="activity-description">User booked ultrasound for next Tuesday</div>
                    </div>
                    <div class="activity-time">15 minutes ago</div>
                </div>

                <div class="activity-item content-activity">
                    <div class="activity-icon">
                        <i class="fas fa-edit"></i>
                    </div>
                    <div class="activity-content">
                        <div class="activity-title">Content updated</div>
                        <div class="activity-description">Health tips section updated with new trimester information</div>
                    </div>
                    <div class="activity-time">1 hour ago</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Page-specific JavaScript -->
    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function() {
            // Set current time for last login
            const now = new Date();
            const timeString = now.toLocaleString('en-US', {
                month: 'short',
                day: 'numeric',
                hour: 'numeric',
                minute: '2-digit',
                hour12: true
            });
            
            const lastLoginElement = document.getElementById('<%= lblLastLogin.ClientID %>');
            if (lastLoginElement) {
                lastLoginElement.textContent = Today, ${timeString};
            }
            
            // Add hover effects to stat cards
            const statCards = document.querySelectorAll('.stat-card');
            statCards.forEach(card => {
                card.addEventListener('mouseenter', function() {
                    this.style.transform = 'translateY(-8px) scale(1.02)';
                });
                
                card.addEventListener('mouseleave', function() {
                    this.style.transform = 'translateY(0) scale(1)';
                });
            });
            
            // Animate activity items on scroll
            const observerOptions = {
                threshold: 0.1,
                rootMargin: '0px 0px -50px 0px'
            };
            
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateX(0)';
                    }
                });
            }, observerOptions);
            
            const activityItems = document.querySelectorAll('.activity-item');
            activityItems.forEach((item, index) => {
                item.style.opacity = '0';
                item.style.transform = 'translateX(-20px)';
                item.style.transition = opacity 0.6s ease ${index * 0.15}s, transform 0.6s ease ${index * 0.15}s;
                observer.observe(item);
            });
        });
    </script>

</asp:Content>
