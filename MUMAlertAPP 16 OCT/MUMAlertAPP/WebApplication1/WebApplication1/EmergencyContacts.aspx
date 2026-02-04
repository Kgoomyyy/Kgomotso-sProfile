<%@ Page Title="Emergency Contacts" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="EmergencyContacts.aspx.cs" Inherits="WebApplication1.WebForm21" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="EmergencyContactsStyles.css" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="emergency-container">
        <div class="emergency-header">
            <div class="emergency-icon">📞</div>
            <div class="header-content">
                <h1>Emergency Contacts</h1>
                <p>Quick access to your trusted contacts</p>
            </div>
        </div>
        
        <div class="info-alert">
            <span class="alert-icon">ℹ️</span>
            <span>Tap on any contact below to call them directly. Your primary contact is highlighted.</span>
        </div>

        <asp:Repeater ID="rptContacts" runat="server">
            <ItemTemplate>
                <div class="contact-card">
                    <%# Convert.ToBoolean(Eval("IsPrimary")) ? "<div class=\"primary-badge\">⭐ Primary Contact</div>" : "" %>
                    
                    <div class="contact-name">
                        <%# Eval("FirstName") %> <%# Eval("LastName") %>
                    </div>
                    
                    <div class="contact-details">
                        <div class="detail-row">
                            <span class="detail-icon">👤</span>
                            <span class="detail-text"><strong>Relationship:</strong> <%# Eval("Relationship") %></span>
                        </div>
                        <div class="detail-row">
                            <span class="detail-icon">📱</span>
                            <span class="detail-text"><strong>Phone:</strong> <%# Eval("PhoneNumber") %></span>
                        </div>
                        <%# !string.IsNullOrEmpty(Eval("Address")?.ToString()) ? 
                            "<div class=\"detail-row\"><span class=\"detail-icon\">📍</span><span class=\"detail-text\"><strong>Address:</strong> " + Eval("Address") + "</span></div>" : "" %>
                        <%# !string.IsNullOrEmpty(Eval("Email")?.ToString()) ? 
                            "<div class=\"detail-row\"><span class=\"detail-icon\">✉️</span><span class=\"detail-text\"><strong>Email:</strong> " + Eval("Email") + "</span></div>" : "" %>
                    </div>
                    
                    <a href="tel:<%# Eval("PhoneNumber") %>" class="call-button">
                        <span class="phone-icon">📞</span>
                        <span>Call <%# Eval("FirstName") %> Now</span>
                    </a>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlNoContacts" runat="server" Visible="false" CssClass="no-contacts">
            <div class="no-contacts-icon">📋</div>
            <h3>No Emergency Contacts Found</h3>
            <p>You haven't added any emergency contacts yet. Please add your next of kin information.</p>
        </asp:Panel>

        <div class="emergency-services">
            <h2>
                <span class="services-icon">🚨</span>
                South African Emergency Services
            </h2>
            
            <a href="tel:10177" class="emergency-btn">
                <div class="emergency-btn-left">
                    <span class="emergency-emoji">🚑</span>
                    <div class="emergency-info">
                        <h4>Emergency Medical Services</h4>
                        <p>Ambulance / Paramedics</p>
                    </div>
                </div>
                <span class="emergency-number">10177</span>
            </a>

            <a href="tel:10111" class="emergency-btn">
                <div class="emergency-btn-left">
                    <span class="emergency-emoji">🚓</span>
                    <div class="emergency-info">
                        <h4>South African Police Service</h4>
                        <p>Emergency Police / SAPS</p>
                    </div>
                </div>
                <span class="emergency-number">10111</span>
            </a>

            <a href="tel:112" class="emergency-btn">
                <div class="emergency-btn-left">
                    <span class="emergency-emoji">📞</span>
                    <div class="emergency-info">
                        <h4>General Emergency</h4>
                        <p>All emergency services (Mobile)</p>
                    </div>
                </div>
                <span class="emergency-number">112</span>
            </a>

            <a href="tel:0800029999" class="emergency-btn">
                <div class="emergency-btn-left">
                    <span class="emergency-emoji">🆘</span>
                    <div class="emergency-info">
                        <h4>Gender-Based Violence</h4>
                        <p>GBV Command Centre</p>
                    </div>
                </div>
                <span class="emergency-number">0800 029 999</span>
            </a>
        </div>
    </div>
</asp:Content>