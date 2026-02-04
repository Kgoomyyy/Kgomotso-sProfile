<%@ Page Title="" Language="C#" Async="true" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="WebApplication1.WebForm1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="masterstylesheet.css" rel="stylesheet" />
    <link href="Welcomestylesheet.css?V3" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="welcome-container">
        <h1><asp:Literal ID="litWelcomeTitle" runat="server" Text="Welcome to MumAlert" /></h1>
        <p><asp:Literal ID="litWelcomeDesc" runat="server" Text="Supporting every mom on her pregnancy journey with personalized care and guidance." /></p>
        
        <!-- Features - 3 features horizontally in one line -->
        <div class="features">
            <div class="feature-box">
                <i class="fas fa-robot"></i>
                <h3><asp:Literal ID="litAITitle" runat="server" Text="AI Health Assistant" /></h3>
                <p><asp:Literal ID="litAIDesc" runat="server" Text="Get instant answers about pregnancy symptoms, nutrition, and baby development 24/7." /></p>
            </div>
            
            <div class="feature-box">
                <i class="fas fa-users"></i>
                <h3><asp:Literal ID="litCommunityTitle" runat="server" Text="Community Support" /></h3>
                <p><asp:Literal ID="litCommunityDesc" runat="server" Text="Connect with other expecting mothers, share experiences, and build lasting friendships." /></p>
            </div>
            
            <div class="feature-box">
                <i class="fas fa-heartbeat"></i>
                <h3><asp:Literal ID="litEmergencyTitle" runat="server" Text="Emergency Support" /></h3>
                <p><asp:Literal ID="litEmergencyDesc" runat="server" Text="Quick access to emergency contacts and healthcare assistance when you need it most." /></p>
            </div>
        </div>
        
        <!-- Button Container -->
        <div class="button-container">
            <!-- Top horizontal buttons -->
            <div class="button-row">
                 <button type="button" class="voice-btn" id="listenBtn" onclick="readPageContent()">
                    
                    <span>Listen to Content</span>
                </button>
                <button type="button" class="get-started-btn" onclick="startApp()">
                    <i class="fas fa-rocket"></i>
                    <span>Get Started</span>
                </button>
            </div>
           
        </div>
    </div>

    <!-- Call to Action -->
    <div class="cta-section">
        <h2><asp:Literal ID="litCTATitle" runat="server" Text="Ready to Start Your Pregnancy Journey?" /></h2>
        <p><asp:Literal ID="litCTADesc" runat="server" Text="Join MumAlert for personalized pregnancy support and guidance." /></p>
        <div class="signup-note">
            <p><asp:Literal ID="litSignupNote" runat="server" Text="Sign up today and get access to all our pregnancy support features!" /></p>
        </div>
    </div>

    <script>
        // Navigate to login page
        function startApp() {
            window.location.href = "Login.aspx";
        }

        // Demo function
        function watchDemo() {
            alert("Demo feature coming soon! This will show you how MumAlert works.");
        }

        // Text-to-speech function
        function readPageContent() {
            if ('speechSynthesis' in window) {
                window.speechSynthesis.cancel();
                
                const welcomeTitle = document.querySelector('.welcome-container h1').textContent;
                const welcomeDesc = document.querySelector('.welcome-container p').textContent;
                
                const features = document.querySelectorAll('.feature-box');
                let featuresText = "Our main features include: ";
                features.forEach(feature => {
                    const title = feature.querySelector('h3').textContent;
                    const desc = feature.querySelector('p').textContent;
                    featuresText += title + ". " + desc + " ";
                });
                
                const ctaTitle = document.querySelector('.cta-section h2').textContent;
                const ctaDesc = document.querySelector('.cta-section p').textContent;
                
                const fullText = `${welcomeTitle}. ${welcomeDesc} ${featuresText} ${ctaTitle} ${ctaDesc}`;
                
                const utterance = new SpeechSynthesisUtterance(fullText);
                utterance.rate = 0.8;
                utterance.pitch = 1;
                utterance.volume = 1;
                
                utterance.onstart = function() {
                    const voiceBtn = document.getElementById('listenBtn');
                    voiceBtn.innerHTML = '<i class="fas fa-stop"></i><span>Stop Reading</span>';
                    voiceBtn.onclick = stopReading;
                };
                
                utterance.onend = function() {
                    resetVoiceButton();
                };
                
                utterance.onerror = function(event) {
                    console.error('Speech error:', event.error);
                    resetVoiceButton();
                };
                
                window.speechSynthesis.speak(utterance);
                
            } else {
                alert('Sorry, your browser does not support text-to-speech functionality.');
            }
        }
        
        function stopReading() {
            window.speechSynthesis.cancel();
            resetVoiceButton();
        }
        
        function resetVoiceButton() {
            const voiceBtn = document.getElementById('listenBtn');
            voiceBtn.innerHTML = '<i class="fas fa-volume-up"></i><span>Listen to Content</span>';
            voiceBtn.onclick = readPageContent;
        }
    </script>
</asp:Content>