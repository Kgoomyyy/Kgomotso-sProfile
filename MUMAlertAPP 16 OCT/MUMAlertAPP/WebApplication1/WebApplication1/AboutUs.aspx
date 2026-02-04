<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AboutUs.aspx.cs" Inherits="WebApplication1.WebForm18" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="AboutUsStyles.css" rel="stylesheet" />
    <link href="masterstylesheet.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="about-main-container">

        <!-- About Header -->
        <div class="about-header">
            <h1>Meet the GirlGuard Network Team</h1>
            <p>
                A passionate group of students dedicated to improving maternal health outcomes 
                for women in rural South Africa through innovative technology solutions.
            </p>
        </div>

        <!-- Team Members -->
        <div class="team-grid">
            <div class="team-member">
                <div class="member-avatar">AK</div>
                <h3 class="member-name">Amanda Ketani</h3>
                <p class="member-role">Project Manager & UI Developer</p>
                <p class="member-description">
                    Oversees project coordination and designed the user interface for intuitive access to key features.
                </p>
            </div>

            <div class="team-member">
                <div class="member-avatar">KM</div>
                <h3 class="member-name">Kgomotso Makopo</h3>
                <p class="member-role">Backend Developer & Database Architect</p>
                <p class="member-description">
                    Developed the backend logic and managed the database design, ensuring secure data handling.
                </p>
            </div>

            <div class="team-member">
                <div class="member-avatar">BF</div>
                <h3 class="member-name">Buhle Fathuse</h3>
                <p class="member-role">Database Overseer & ERD Developer</p>
                <p class="member-description">
                    Created the ERDs and ensured strong data integrity within the database.
                </p>
            </div>

            <div class="team-member">
                <div class="member-avatar">SZ</div>
                <h3 class="member-name">Sinalo Zimi Sxovana</h3>
                <p class="member-role">Business Analyst & UML Designer</p>
                <p class="member-description">
                    Designed system workflows, UML diagrams, and business process documentation.
                </p>
            </div>

            <div class="team-member">
                <div class="member-avatar">CM</div>
                <h3 class="member-name">Chulumanco Mzanywa</h3>
                <p class="member-role">Process Analyst & Documentation Specialist</p>
                <p class="member-description">
                    Developed activity diagrams and user flow documentation for a consistent system structure.
                </p>
            </div>
        </div>

        <!-- Project Info -->
        <div class="project-info">
            <h2>About MumAlert</h2>
            <p>
                MumAlert is a Phase 1 web-based platform developed as part of our third-year 
                Information Systems project at the University of Fort Hare. It supports 
                <strong>UN Sustainable Development Goal 3 (Good Health and Well-Being)</strong> by 
                offering pregnant women access to essential health services, peer support, and emergency contact tools.
            </p>
            <p>
                Built using <strong>ASP.NET</strong>, <strong>C#</strong>, and <strong>Microsoft SQL Server</strong>, 
                it showcases our commitment to developing impactful, technology-driven health solutions.
            </p>
            
            <div class="project-details">
                <p><strong>University:</strong> University of Fort Hare</p>
                <p><strong>Department:</strong> Information Systems</p>
                <p><strong>Project Year:</strong> 2024/2025</p>
                <p><strong>Supervisor:</strong> Mr. D. Boucher</p>
            </div>

            <a href="Default.aspx" class="back-button">← Back to Home</a>
        </div>

    </div>
</asp:Content>
