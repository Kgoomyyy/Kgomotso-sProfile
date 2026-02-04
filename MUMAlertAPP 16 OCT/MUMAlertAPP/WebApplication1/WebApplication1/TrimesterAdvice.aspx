<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="TrimesterAdvice.aspx.cs" Inherits="WebApplication1.WebForm12" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="TrimesterStyles.css" rel="stylesheet" />
    <link href="UserDashStyles.css" rel="stylesheet" />
    <link href="PregWomanDashstylesheet.css" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="trimester-advice-container">
        <!-- Header Section -->
        <div class="trimester-header">
            <div class="trimester-icon">
                <i class="fas fa-baby"></i>
            </div>
            <h1 class="trimester-title">
                <asp:Label ID="lblTrimesterTitle" runat="server" Text="Welcome to Your New Trimester!" />
            </h1>
            <p class="trimester-subtitle">
                <asp:Label ID="lblTrimesterSubtitle" runat="server" Text="Personalized guidance for your pregnancy journey" />
            </p>
        </div>

        <!-- Welcome Message -->
        <div class="welcome-message">
            <h3 style="color: #004d40; margin-bottom: 1rem;">
                <i class="fas fa-heart" style="color: #e91e63;"></i>
                Congratulations, <asp:Label ID="lblUserName" runat="server" Text="" />!
            </h3>
            <p style="margin: 0; font-size: 1.1rem; line-height: 1.6;">
                <asp:Label ID="lblWelcomeMessage" runat="server" Text="" />
            </p>
        </div>

        <!-- Advice Grid -->
        <div class="advice-grid">
            <asp:Repeater ID="rptTrimesterAdvice" runat="server">
                <ItemTemplate>
                    <div class="advice-card">
                        <div class="advice-icon">
                            <i class="<%# Eval("AdviceIcon") %>"></i>
                        </div>
                        <h3 class="advice-title"><%# Eval("AdviceTitle") %></h3>
                        <p class="advice-content"><%# Eval("AdviceContent") %></p>
                        <span class="advice-category"><%# Eval("AdviceCategory") %></span>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Download Section -->
        <div class="download-section">
            <h3 style="color: #004d40; margin-bottom: 1rem;">
                <i class="fas fa-download" style="color: #e91e63;"></i>
                Take Your Advice With You
            </h3>
            <p style="color: #666; margin-bottom: 2rem; font-size: 1.1rem;">
                Download a beautifully formatted PDF of your trimester advice to keep for offline reference. 
                All your downloads are automatically saved to your Downloads page.
            </p>
            
            <div class="loading-spinner" id="loadingSpinner"></div>
            
            <div class="success-message" id="successMessage">
                <i class="fas fa-check-circle"></i>
                Your trimester advice has been successfully downloaded and saved to your Downloads page!
            </div>

           <asp:HiddenField ID="HiddenField1" runat="server" />
            <asp:DropDownList ID="ddlTrimester" runat="server" AutoPostBack="true">
                <asp:ListItem Text="First Trimester" Value="FirstTrimester" />
                <asp:ListItem Text="Second Trimester" Value="SecondTrimester" />
                <asp:ListItem Text="Third Trimester" Value="ThirdTrimester" />
            </asp:DropDownList>

            <asp:Button ID="btnDownloadPDF" runat="server" Text="Download Trimester Tips" OnClick="btnDownloadPDF_Click" />

        <!-- Hidden fields for JavaScript -->
        <asp:HiddenField ID="hfCurrentTrimester" runat="server" />
        <asp:HiddenField ID="hfDownloadSuccess" runat="server" Value="false" />
    </div>

    <script type="text/javascript">
        function showLoading() {
            document.getElementById('loadingSpinner').style.display = 'block';
            document.getElementById('<%= btnDownloadPDF.ClientID %>').style.display = 'none';
        }

        function hideLoading() {
            document.getElementById('loadingSpinner').style.display = 'none';
            document.getElementById('<%= btnDownloadPDF.ClientID %>').style.display = 'inline-block';
        }

        function showSuccess() {
            document.getElementById('successMessage').classList.add('show');
            setTimeout(function() {
                document.getElementById('successMessage').classList.remove('show');
            }, 5000);
        }

        // Check if download was successful
        window.onload = function() {
            var downloadSuccess = document.getElementById('<%= hfDownloadSuccess.ClientID %>').value;
            if (downloadSuccess === 'true') {
                hideLoading();
                showSuccess();
                // Reset the flag
                document.getElementById('<%= hfDownloadSuccess.ClientID %>').value = 'false';
            }
        };

        // Add smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                document.querySelector(this.getAttribute('href')).scrollIntoView({
                    behavior: 'smooth'
                });
            });
        });

        // Add entrance animation on scroll
        function addScrollAnimation() {
            const cards = document.querySelectorAll('.advice-card');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, {
                threshold: 0.1
            });

            cards.forEach(card => {
                observer.observe(card);
            });
        }

        document.addEventListener('DOMContentLoaded', addScrollAnimation);
    </script>
</asp:Content>