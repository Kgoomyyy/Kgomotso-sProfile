<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="AdminDash.aspx.cs" Inherits="WebApplication1.WebForm5" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="dashboard.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <!-- Dashboard Header -->
    <section class="dashboard-header">
        <h1>Welcome, Admin</h1>
        <p>Monitor and manage the MumAlert system in real time</p>
    </section>
    <!-- Statistics -->
    <section class="stats">
        <div class="stat-card">
            <i class="fas fa-users"></i>
            <h3>Registered Users</h3>
            <p><asp:Label ID="lblActiveUsers" runat="server" Text="0"></asp:Label></p>
        </div>
        <div class="stat-card">
            <i class="fas fa-calendar-check"></i>
            <h3>Upcoming Appointments</h3>
            <p><asp:Label ID="lblAppointments" runat="server" Text="0"></asp:Label></p>
        </div>
        <div class="stat-card">
            <i class="fas fa-bell"></i>
            <h3>Emergency Alerts Today</h3>
            <p><asp:Label ID="lblEmergencyAlerts" runat="server" Text="0"></asp:Label></p>
        </div>
    </section>
    <!-- Features -->
    <section class="features-dashboard">
        <h2>Admin Features</h2>
        <div class="features-grid">
            <div class="feature-card"><i class="fas fa-users-cog"></i><h3>User Management</h3><p>Manage accounts & permissions</p></div>
            <div class="feature-card"><i class="fas fa-heartbeat"></i><h3>Health Monitoring</h3><p>Track vital signs & trends</p></div>
            <div class="feature-card"><i class="fas fa-comments"></i><h3>Community Chat</h3><p>Moderate and oversee discussions</p></div>
            <div class="feature-card"><i class="fas fa-robot"></i><h3>Chatbot Reports</h3><p>Analyze chatbot queries</p></div>
        </div>
    </section>
    <!-- Footer -->
    <footer class="main-footer">
        <div>
            &copy; 2025 MumAlert. All rights reserved. | Empowering mothers, nurturing communities.
        </div>
    </footer>
</asp:Content>