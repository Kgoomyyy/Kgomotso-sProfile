<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="PregDashboard.aspx.cs" Inherits="WebApplication1.WebForm3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link href="UserDashStyles.css" rel="stylesheet" />
    <link href="PregWomanDashstylesheet.css?V3" rel="stylesheet" />
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePageMethods="true" />
<div class="dashboard-container">
        <!-- Welcome Section -->
        <div class="welcome-section">
            <h1>Welcome back, <asp:Label ID="lblUserName" runat="server" Text="" />! 👋</h1>
            <p>You're doing amazing! Here's your pregnancy journey at a glance.</p>
            
            <div class="pregnancy-progress">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h3>Week <asp:Label ID="lblCurrentWeek" runat="server" Text="0" /></h3>
                        <p><asp:Label ID="lblTrimester" runat="server"  /> <asp:Label ID="lblBabySize" runat="server" Text="" /></p>
                    </div>
                    <div style="text-align: right;">
                        <strong style="font-size: 1.2rem;"><asp:Label ID="lblDaysToGo" runat="server" Text="0" /> days to go!</strong>
                    </div>
                </div>
                <div class="progress-bar">
                    <div class="progress-fill" id="progressBar" runat="server"></div>
                </div>
            </div>
        </div>

        <!-- Quick Stats -->
        <div class="quick-stats" style="display: grid !important; grid-template-columns: 1fr 1fr 1fr 1fr !important; gap: 2rem !important;">
            <div class="stat-card">
                <span class="stat-number"><asp:Label ID="lblWeeksPregnant" runat="server" Text="0" /></span>
                <div class="stat-label">Weeks Pregnant</div>
            </div>
            <div class="stat-card">
                <span class="stat-number"><asp:Label ID="lblUpcomingAppointments" runat="server" Text="0" /></span>
                <div class="stat-label">Upcoming Appointments</div>
            </div>
            <div class="stat-card">
                <span class="stat-number"><asp:Label ID="lblCommunityFriends" runat="server" Text="0" /></span>
                <div class="stat-label">Community Friends</div>
            </div>
            <div class="stat-card">
                <span class="stat-number"><asp:Label ID="lblTipsReceived" runat="server" Text="0" /></span>
                <div class="stat-label">Tips Downloaded</div>
            </div>
        </div>

        <!-- Main Dashboard Grid -->
        <div class="dashboard-grid" style="display: grid !important; grid-template-columns: 1fr 1fr !important; gap: 2.5rem !important;">
            <div class="dashboard-card emergency-card">
    <div class="card-header">
        <div class="card-icon">
            <i class="fas fa-exclamation-triangle"></i>
        </div>
        <div>
            <h3>Emergency Support</h3>
            <p>24/7 help when you need it most</p>
        </div>
    </div>
    <p>Having contractions or feeling concerned? Get immediate help from medical professionals.</p>
    
    <!-- Emergency Button - Server-side postback -->
    <asp:Button ID="btnEmergency" runat="server" 
    Text=""
    CssClass="btn btn-danger mt-3" 
    OnClientClick="showConfirmModal(); return false;" 
    UseSubmitBehavior="false"
    style="width: 100%; 
           padding: 3rem 2rem; 
           font-size: 1.8rem; 
           font-weight: 800; 
           background: linear-gradient(135deg, #d81b60 0%, #c2185b 100%); 
           border: none; 
           border-radius: 16px; 
           color: white; 
           text-transform: uppercase; 
           letter-spacing: 3px;
           box-shadow: 0 10px 30px rgba(216, 27, 96, 0.4), 0 0 0 2px rgba(216, 27, 96, 0.1);
           cursor: pointer;
           transition: all 0.3s ease;
           animation: emergencyPulse 1.5s infinite;
           line-height: 1.6;
           min-height: 140px;
           display: flex;
           align-items: center;
           justify-content: center;
           word-wrap: break-word;
           white-space: pre-line;
           margin: 2rem 0;
           text-shadow: 0 2px 4px rgba(0,0,0,0.2);" />

                <asp:Button ID="btnConfirmEmergency" runat="server"
    Style="display:none;"
    OnClick="btnEmergency_Click" />
                
    
    <div style="margin-top: 1rem; font-size: 0.85rem; color: #666; text-align: center;">
        <i class="fas fa-info-circle"></i> This connects you with emergency services immediately
    </div>
</div>

 
<style>
    @keyframes emergencyPulse {
        0%, 100% {
            transform: scale(1);
            box-shadow: 0 8px 25px rgba(220, 53, 69, 0.5);
        }
        50% {
            transform: scale(1.02);
            box-shadow: 0 10px 35px rgba(220, 53, 69, 0.8);
        }
    }
    
    .emergency-card .btn:hover {
        transform: scale(1.03) !important;
        box-shadow: 0 12px 35px rgba(220, 53, 69, 0.7) !important;
        background: linear-gradient(135deg, #c82333 0%, #bd2130 100%) !important;
        animation: none !important;
    }
    
    .emergency-card .btn:active {
        transform: scale(0.98) !important;
    }
</style>
            <div class="dashboard-card chatbot-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-robot"></i>
                    </div>
                    <div>
                        <h3>AI Pregnancy Assistant</h3>
                        <p>Get instant answers to your questions</p>
                    </div>
                </div>
                <p>Your personal AI assistant is ready to help with any pregnancy-related questions, available 24/7.</p>
                <div style="background: #F0F8FF; padding: 1rem; border-radius: 8px; margin: 1rem 0;">
                    <strong>How to use:</strong>
                    <ul style="margin: 0.5rem 0; padding-left: 1.5rem; color: #666;">
                        <li>Click the chat icon in the bottom right corner</li>
                        <li>Type or speak your questions</li>
                        <li>Get instant, personalized responses</li>
                        <li>Ask about symptoms, nutrition, baby development & more</li>
                    </ul>
                </div>
                <div style="font-size: 0.9rem; color: #666; text-align: center; margin-top: 1rem;">
                    <i class="fas fa-comment-dots"></i> Your AI assistant is always just a click away!
                </div>
            </div>


            <!-- Community Platform Card -->
<div class="dashboard-card community-card">
    <div class="card-header">
        <div class="card-icon">
            <i class="fas fa-users"></i>
        </div>
        <div>
            <h3>Mummy Community</h3>
            <p>Connect with other expecting mothers</p>
        </div>
    </div>
    <div class="community-preview">
        <asp:Repeater ID="rptCommunityPosts" runat="server">
            <ItemTemplate>
                <div class="community-post">
                    <strong><%# Eval("Username") %>:</strong> "<%# Eval("PostContent") %>"
                    <div style="font-size: 0.8rem; color: #666; margin-top: 0.5rem;">
                        <%# Eval("ReplyCount") %> replies • <%# Eval("TimeAgo") %>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <div id="communityLoading" runat="server" class="loading">Loading community posts...</div>
    </div>

     <!-- Community Features -->
    <div style="background: linear-gradient(135deg, #FFF0F5 0%, #FFE4E1 100%); padding: 1.2rem; border-radius: 12px; margin-bottom: 1.5rem;">
        <strong style="color: #FF69B4; display: block; margin-bottom: 0.8rem;">
            <i class="fas fa-star"></i> What You Can Do:
        </strong>
        <ul style="margin: 0; padding-left: 1.5rem; color: #555; line-height: 1.8;">
            <li><strong>Join Discussion Groups:</strong> Connect in trimester-specific groups and explore topics like nutrition, exercise, and baby names</li>
            
        </ul>
    </div>

</div>

<!-- Calendar & Appointments Card -->
<div class="dashboard-card calendar-card">
    <div class="card-header">
        <div class="card-icon">
            <i class="fas fa-calendar-alt"></i>
        </div>
        <div>
            <h3>Appointments & Reminders</h3>
            <p>Never miss an important date</p>
        </div>
    </div>
    <p>Stay organized throughout your pregnancy journey with our comprehensive appointment tracking system.</p>
    <div style="background: #F0F8FF; padding: 1rem; border-radius: 8px; margin: 1rem 0;">
        <strong>Features include:</strong>
        <ul style="margin: 0.5rem 0; padding-left: 1.5rem; color: #666;">
            <li>Schedule prenatal checkups and ultrasounds</li>
            <li>Set reminders for important dates</li>
            <li>Track doctor visits and test results</li>
            <li>Get notifications before appointments</li>
        </ul>
    </div>
    <div style="font-size: 0.9rem; color: #666; text-align: center; margin-top: 1rem;">
        <i class="fas fa-info-circle"></i> Manage all your appointments in one convenient place
    </div>
</div>

<!-- Trimester Tips Card -->
<div class="dashboard-card tips-card">
    <div class="card-header">
        <div class="card-icon">
            <i class="fas fa-lightbulb"></i>
        </div>
        <div>
            <h3>Pregnancy Tips</h3>
            <p>Personalized advice for your journey</p>
        </div>
    </div>
    <div class="trimester-selector">
        <button class="trimester-btn" onclick="showTips(1)">1st</button>
        <button class="trimester-btn" onclick="showTips(2)">2nd</button>
        <button class="trimester-btn" onclick="showTips(3)">3rd</button>
    </div>
    <div id="tips-content">
        <asp:Repeater ID="rptTips" runat="server">
            <ItemTemplate>
                <div class="tip-card">
                    <strong><%# Eval("TipIcon") %> <%# Eval("TipTitle") %>:</strong> <%# Eval("TipContent") %>
                </div>
            </ItemTemplate>
        </asp:Repeater>
        <div id="tipsLoading" runat="server" class="loading">Loading tips...</div>
    </div>
    <button type="button" class="action-button" onclick="viewAllTips()">
    <i class="fas fa-list"></i> View All Tips
</button>
</div>


          <!-- Adoption Support Card -->
            <div class="dashboard-card adoption-card">
                <div class="card-header">
                    <div class="card-icon">
                        <i class="fas fa-hands-helping"></i>
                    </div>
                    <div>
                        <h3>Adoption Support</h3>
                        <p>Confidential guidance and resources</p>
                    </div>
                </div>
                <p>If you're considering adoption, we're here to support you with compassionate guidance and connect you with trusted agencies.</p>
                
                <div style="background: linear-gradient(135deg, #E8F5E9 0%, #C8E6C9 100%); padding: 1.2rem; border-radius: 12px; margin: 1.5rem 0;">
                    <strong style="color: #2E7D32; display: block; margin-bottom: 0.8rem;">
                        <i class="fas fa-heart"></i> Support Services Available:
                    </strong>
                    <ul style="margin: 0; padding-left: 1.5rem; color: #555; line-height: 1.8;">
                        
                        <li><strong>Agency Connections:</strong> Get matched with reputable, licensed adoption agencies</li>
                       
                    </ul>
                </div>
                 <div style="font-size: 0.9rem; color: #666; text-align: center; margin-top: 1rem;">
        <i class="fas fa-info-circle"></i> Get connected with adoption agencies
    </div>
               
            </div>

    <!-- Emergency Modal -->
    <div id="emergencyModal" class="modal"  style="display:none;">
        <div class="modal-content">
            <span class="close" onclick="closeModal('emergencyModal')">&times;</span>
            <h2 style="color: #FF69B4;">🚨 Emergency Response Activated</h2>
            <p>We're connecting you with emergency services...</p>
            <div style="background: #FFE4E1; padding: 1rem; border-radius: 8px; margin: 1rem 0;">
                <strong>Actions taken:</strong><br>
                <div id="emergencyActions">
                    ✓ Emergency contacts notified<br>
                    ✓ Nearest hospital contacted<br>
                    ✓ Your location shared<br>
                </div>
            </div>
            <button class="emergency-button" onclick="closeModal('emergencyModal')">I'm Safe Now</button>
        </div>
    </div>

    <!-- Appointment Modal -->
    <div id="appointmentModal" class="modal"  style="display:none;">
        <div class="modal-content">
            <span class="close" onclick="closeModal('appointmentModal')">&times;</span>
            <h2>📅 Add New Appointment</h2>
            <form style="margin-top: 1rem;" onsubmit="return addAppointment(event)">
                
                <div style="margin-bottom: 1rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 500;">Appointment Type:</label>
                    <select id="appointmentType" style="width: 100%; padding: 0.8rem; border: 1px solid #ddd; border-radius: 8px;">
                        <option>Prenatal Checkup</option>
                        <option>Ultrasound</option>
                        <option>Blood Test</option>
                        <option>Specialist Consultation</option>
                        <option>Emergency Visit</option>
                    </select>
                </div>
                <div style="margin-bottom: 1rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 500;">Date & Time:</label>
                    <input type="datetime-local" id="appointmentDateTime" style="width: 100%; padding: 0.8rem; border: 1px solid #ddd; border-radius: 8px;">
                </div>
                <div style="margin-bottom: 1rem;">
                    <label style="display: block; margin-bottom: 0.5rem; font-weight: 500;">Doctor/Clinic:</label>
                    <input type="text" id="doctorName" placeholder="Enter doctor or clinic name" style="width: 100%; padding: 0.8rem; border: 1px solid #ddd; border-radius: 8px;">
                </div>
                <button type="submit" class="action-button">Add Appointment</button>
            </form>
        </div>
    </div>

         <div id="emergencyConfirmModal" class="modal" style="display:none;">
            <div class="modal-content" style="max-width:400px; border-left:6px solid #dc3545;">
                <span class="close" onclick="closeConfirmModal()">&times;</span>
                <h3 style="color:#dc3545;">🚨 Confirm Emergency</h3>
                <p><strong>Warning:</strong> Triggering this will alert emergency services immediately.<br>
                Legal action may be taken if abused. Are you sure you want to continue?</p>
                <div style="text-align:right; margin-top:1rem;">
                    <button onclick="closeConfirmModal()" class="btn btn-secondary">Cancel</button>
                    <button type="button" class="btn btn-danger" onclick="confirmEmergency()">CONFIRM</button>
                </div>
            </div>
        </div>

        <style>
        .modal { 
            position: fixed; top:0; left:0; width:100%; height:100%; 
            background: rgba(0,0,0,0.5); display:flex; align-items:center; justify-content:center; z-index:9999; 
        }
        .modal-content { background:#fff; padding:1.5rem; border-radius:12px; position:relative; }
        .modal-content .close { position:absolute; top:10px; right:15px; cursor:pointer; font-size:1.2rem; }
        </style>

     <script>
         // Set progress bar width based on current week
         function updateProgressBar() {
             const currentWeek = parseInt('<%= lblCurrentWeek.Text %>') || 0;
             const progressPercent = (currentWeek / 40) * 100;
             document.getElementById('progressBar').style.width = progressPercent + '%';
         }

         // Set active trimester button based on current week - FIXED VERSION
function setActiveTrimester() {
    const currentWeek = parseInt('<%= lblCurrentWeek.Text %>') || 0;
    let activeTrimester = 1;
    
    // Calculate which trimester based on weeks
    if (currentWeek > 13 && currentWeek <= 26) {
        activeTrimester = 2;
    } else if (currentWeek > 26) {
        activeTrimester = 3;
    }
    
    // Set active class on the correct button
    const trimesterButtons = document.querySelectorAll('.trimester-btn');
    trimesterButtons.forEach((btn, index) => {
        btn.classList.remove('active'); // Remove active from all first
        if (index + 1 === activeTrimester) {
            btn.classList.add('active');
        }
    });
    
    // Store the active trimester in a data attribute for persistence
    document.querySelectorAll('.trimester-btn').forEach((btn, index) => {
        btn.setAttribute('data-trimester', index + 1);
    });
}

        // Add appointment function
        function addAppointment(event) {
            event.preventDefault();
            
            const appointmentData = {
                appointmentType: document.getElementById('appointmentType').value,
                appointmentDateTime: document.getElementById('appointmentDateTime').value,
                doctorName: document.getElementById('doctorName').value
            };

            fetch('Dashboard.aspx/AddAppointment', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/json'
                },
                body: JSON.stringify(appointmentData)
            })
            .then(response => response.json())
            .then(data => {
                if (data.d === 'success') {
                    alert('Appointment added successfully!');
                    closeModal('appointmentModal');
                    location.reload(); // Refresh to show new appointment
                } else {
                    alert('Error adding appointment. Please try again.');
                }
            })
            .catch(error => {
                console.error('Add appointment error:', error);
                alert('Error adding appointment. Please try again.');
            });
        }

        // Modal functions
        function closeModal(modalId) {
            document.getElementById(modalId).style.display = 'none';
        }

        // Feature functions
        function openChatbot() {
            window.location.href = 'Chatbot.aspx';
        }

        function openCommunity() {
            window.location.href = 'Community.aspx';
        }

        function openCalendar() {
            document.getElementById('appointmentModal').style.display = 'block';
        }

        function openAdoptionSupport() {
            window.location.href = 'AdoptionSupport.aspx';
        }

        function viewAllTips() {
            const currentWeek = parseInt('<%= lblCurrentWeek.Text %>') || 0;
            let trimester = "FirstTrimester";
            if (currentWeek > 13 && currentWeek <= 26) trimester = "SecondTrimester";
            else if (currentWeek > 26) trimester = "ThirdTrimester";

            window.location.href = 'TrimesterAdvice.aspx?trimester=' + encodeURIComponent(trimester);
        }


        function showTips(trimester) {
    // Get the clicked button
    const clickedButton = event.target;
    
    // Remove active class from all buttons
    document.querySelectorAll('.trimester-btn').forEach(btn => btn.classList.remove('active'));
    
    // Add active class to clicked button
    clickedButton.classList.add('active');

    // Show loading
    document.getElementById('tips-content').innerHTML = '<div class="loading">Loading tips...</div>';

    // Fetch tips for selected trimester
    fetch('Dashboard.aspx/GetTrimesterTips', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/json'
        },
        body: JSON.stringify({ trimester: trimester })
    })
    .then(response => response.json())
    .then(data => {
        if (data.d) {
            document.getElementById('tips-content').innerHTML = data.d;
        }
    })
    .catch(error => {
        console.error('Tips loading error:', error);
        document.getElementById('tips-content').innerHTML = '<div class="loading">Error loading tips</div>';
    });
}

      

        function getWeekFromLabel() {
            var label = document.getElementById('<%= lblCurrentWeek.ClientID %>');
             if (!label) return 0;
             var text = label.innerText || label.textContent || "0";
             // extract digits only (handles "12 / 40" or "12")
             var digits = text.replace(/\D/g, '');
             return parseInt(digits || "0", 10);
         }

         function showConfirmModal() {
            document.getElementById('emergencyConfirmModal').style.display = 'flex';
         }

        function closeConfirmModal() {
            document.getElementById('emergencyConfirmModal').style.display = 'none';
        }

        function confirmEmergency() {
            // Trigger the server-side btnEmergency_Click
            __doPostBack('<%= btnConfirmEmergency.UniqueID %>', '');
            closeConfirmModal();
        }

document.addEventListener('DOMContentLoaded', function() {
    updateProgressBar();
    setActiveTrimester(); // This will highlight the correct trimester button
    
    // Animate cards on load
    const cards = document.querySelectorAll('.dashboard-card');
    cards.forEach((card, index) => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        setTimeout(() => {
            card.style.transition = 'all 0.5s ease';
            card.style.opacity = '1';
            card.style.transform = 'translateY(0)';
        }, index * 100);
    });
});

     </script>
</asp:Content>
