<%@ Page Title="" Language="C#" MasterPageFile="~/Dashboard.Master" AutoEventWireup="true" CodeBehind="PregnancyJourney.aspx.cs" Inherits="WebApplication1.WebForm22" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="PregnancyJourneyStyles.css" rel="stylesheet" type="text/css" />
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="pregnancy-container">
        <div class="journey-header">
            <div class="header-left">
                <div class="pregnancy-icon">👶</div>
                <div class="header-text">
                    <h1>Your Pregnancy Journey</h1>
                    <p>Track your baby's growth week by week</p>
                </div>
            </div>
            <div class="week-badge">
                <div class="week-number">
                    <asp:Label ID="lblCurrentWeek" runat="server" Text="0"></asp:Label>
                </div>
                <div class="week-label">Weeks</div>
            </div>
        </div>

        <asp:Panel ID="pnlMilestone" runat="server" Visible="false" CssClass="milestone-alert">
            <span style="font-size: 28px;">🎉</span>
            <div>
                <strong>Milestone Alert!</strong>
                <asp:Label ID="lblMilestone" runat="server"></asp:Label>
            </div>
        </asp:Panel>

        <div class="progress-section">
            <div class="progress-header">
                <h3>Pregnancy Progress</h3>
                <span class="trimester-label">
                    <asp:Label ID="lblTrimester" runat="server" Text="First Trimester"></asp:Label>
                </span>
            </div>
            <div class="progress-bar-container">
                <div class="progress-bar-fill" id="progressBar" style="width: 0%;">
                    <asp:Label ID="lblProgress" runat="server" Text="0%"></asp:Label>
                </div>
            </div>
        </div>

        <div class="main-content-grid">
            <div>
                <div class="baby-info-card">
                    <div class="baby-info-header">
                        <h2>Your Baby This Week</h2>
                        <div class="baby-illustration">
                            <asp:Label ID="lblBabyEmoji" runat="server" Text="🤰"></asp:Label>
                        </div>
                    </div>

                    <div class="baby-size">
                        <div class="size-comparison">
                            <div class="comparison-icon">
                                <asp:Label ID="lblComparisonIcon" runat="server" Text="🫘"></asp:Label>
                            </div>
                            <div class="size-text">
                                <h3>
                                    <asp:Label ID="lblComparison" runat="server" Text="Size of a poppy seed"></asp:Label>
                                </h3>
                                <p>Your baby is growing!</p>
                            </div>
                        </div>

                        <div class="measurements">
                            <div class="measurement-item">
                                <strong>
                                    <asp:Label ID="lblLength" runat="server" Text="0.1 cm"></asp:Label>
                                </strong>
                                <span>Length</span>
                            </div>
                            <div class="measurement-item">
                                <strong>
                                    <asp:Label ID="lblWeight" runat="server" Text="< 1 g"></asp:Label>
                                </strong>
                                <span>Weight</span>
                            </div>
                        </div>
                    </div>

                    <div class="development-section">
                        <h4>
                            <span>📝</span> Development This Week
                        </h4>
                        <p>
                            <asp:Label ID="lblDevelopment" runat="server"></asp:Label>
                        </p>
                    </div>
                </div>
            </div>

            <div>
                <div class="fetus-visual-card">
                    <h3>Baby's Development</h3>
                    <div class="fetus-illustration">
                        <svg class="fetus-svg" viewBox="0 0 200 200" xmlns="http://www.w3.org/2000/svg">
                            <!-- Amniotic sac -->
                            <ellipse cx="100" cy="100" rx="85" ry="90" fill="#e6f7ff" opacity="0.6"/>
                            
                            <!-- Fetus body (gets bigger based on week) -->
                            <ellipse id="fetusBody" cx="100" cy="110" rx="35" ry="45" fill="#ffc0cb"/>
                            
                            <!-- Fetus head -->
                            <circle id="fetusHead" cx="100" cy="70" r="25" fill="#ffc0cb"/>
                            
                            <!-- Facial features (appear after week 8) -->
                            <g id="facialFeatures" opacity="0">
                                <circle cx="93" cy="68" r="2" fill="#333"/>
                                <circle cx="107" cy="68" r="2" fill="#333"/>
                                <path d="M 95 75 Q 100 77 105 75" stroke="#333" fill="none" stroke-width="1"/>
                            </g>
                            
                            <!-- Arms (appear after week 7) -->
                            <g id="arms" opacity="0">
                                <ellipse cx="70" cy="100" rx="8" ry="20" fill="#ffc0cb" transform="rotate(-30 70 100)"/>
                                <ellipse cx="130" cy="100" rx="8" ry="20" fill="#ffc0cb" transform="rotate(30 130 100)"/>
                            </g>
                            
                            <!-- Legs (appear after week 8) -->
                            <g id="legs" opacity="0">
                                <ellipse cx="90" cy="145" rx="8" ry="22" fill="#ffc0cb" transform="rotate(-10 90 145)"/>
                                <ellipse cx="110" cy="145" rx="8" ry="22" fill="#ffc0cb" transform="rotate(10 110 145)"/>
                            </g>
                            
                            <!-- Umbilical cord -->
                            <path id="umbilicalCord" d="M 100 155 Q 85 170 75 185" stroke="#e91e63" fill="none" stroke-width="3" opacity="0.7"/>
                            
                            <!-- Placenta indicator -->
                            <ellipse cx="75" cy="185" rx="15" ry="10" fill="#e91e63" opacity="0.5"/>
                        </svg>
                    </div>
                    <div class="fetus-details">
                        <p><strong>Real Development:</strong> Your baby is growing rapidly! Major organs are forming and your little one is becoming more human-like every day. 💕</p>
                    </div>
                </div>
            </div>
        </div>

        <div class="tips-section">
            <h3><span>💡</span> Tips & Advice</h3>
            <asp:Repeater ID="rptTips" runat="server">
                <ItemTemplate>
                    <div class="tip-card">
                        <h4>
                            <span><%# Eval("Icon") %></span>
                            <%# Eval("Title") %>
                        </h4>
                        <p><%# Eval("Description") %></p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>

    <script>
        // Animate progress bar on page load
        window.addEventListener('load', function() {
            const progressBar = document.getElementById('progressBar');
            if (progressBar) {
                const targetWidth = progressBar.style.width;
                progressBar.style.width = '0%';
                setTimeout(function() {
                    progressBar.style.width = targetWidth;
                }, 100);
            }

            // Animate fetus based on week
            animateFetus();
        });

        function animateFetus() {
            // Get the current week from the label
            const weekLabel = document.querySelector('.week-number');
            if (!weekLabel) return;
            
            const weekText = weekLabel.textContent.trim();
            const week = parseInt(weekText);

            if (isNaN(week)) return;

            // Scale fetus based on week
            const fetusBody = document.getElementById('fetusBody');
            const fetusHead = document.getElementById('fetusHead');
            const facialFeatures = document.getElementById('facialFeatures');
            const arms = document.getElementById('arms');
            const legs = document.getElementById('legs');

            if (fetusBody && fetusHead) {
                // Scale increases with weeks
                const scale = 1 + (week / 40) * 0.8;
                fetusBody.setAttribute('rx', 35 * scale);
                fetusBody.setAttribute('ry', 45 * scale);
                fetusHead.setAttribute('r', 25 * scale);

                // Show facial features after week 8
                if (week >= 8 && facialFeatures) {
                    facialFeatures.style.opacity = '1';
                }

                // Show arms after week 7
                if (week >= 7 && arms) {
                    arms.style.opacity = '1';
                }

                // Show legs after week 8
                if (week >= 8 && legs) {
                    legs.style.opacity = '1';
                }
            }
        }
    </script>
</asp:Content>