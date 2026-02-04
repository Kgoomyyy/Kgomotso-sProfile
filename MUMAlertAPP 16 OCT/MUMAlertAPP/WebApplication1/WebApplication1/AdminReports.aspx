<%@ Page Title="" Language="C#" MasterPageFile="~/AdminDashboard.Master" AutoEventWireup="true" CodeBehind="AdminReports.aspx.cs" Inherits="WebApplication1.WebForm25" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="AdminReports.css" rel="stylesheet" />
    <!-- Chart.js Library -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
    <!-- jsPDF for PDF generation -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.31/jspdf.plugin.autotable.min.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="reports-container">
        
        <!-- Page Header -->
        <div class="reports-header">
            <h1>📊 Admin Reports Dashboard</h1>
            <p>Comprehensive insights and analytics for your maternal health system</p>
            <button class="download-all-btn" onclick="downloadAllReports()">
                <span>📥</span> Download All Reports (PDF)
            </button>
        </div>

        <!-- Quick Statistics Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-card-header">
                    <div>
                        <div class="stat-label">Total Pregnant Women</div>
                        <div class="stat-value"><asp:Label ID="lblTotalWomen" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-icon primary">👶</div>
                </div>
                <div class="stat-change positive">
                    ↑ <asp:Label ID="lblNewThisMonth" runat="server" Text="0" /> new this month
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-card-header">
                    <div>
                        <div class="stat-label">Total Emergencies</div>
                        <div class="stat-value"><asp:Label ID="lblTotalEmergencies" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-icon danger">🚨</div>
                </div>
                <div class="stat-change">
                    <asp:Label ID="lblEmergenciesToday" runat="server" Text="0" /> today
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-card-header">
                    <div>
                        <div class="stat-label">Community Engagement</div>
                        <div class="stat-value"><asp:Label ID="lblTotalPosts" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-icon success">💬</div>
                </div>
                <div class="stat-change">
                    <asp:Label ID="lblActiveUsers" runat="server" Text="0" /> active users
                </div>
            </div>

            <div class="stat-card">
                <div class="stat-card-header">
                    <div>
                        <div class="stat-label">Total Downloads</div>
                        <div class="stat-value"><asp:Label ID="lblTotalDownloads" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-icon warning">📥</div>
                </div>
                <div class="stat-change">
                    <asp:Label ID="lblDownloadsToday" runat="server" Text="0" /> today
                </div>
            </div>
        </div>

        <!-- REPORT 1: Pregnancy Stage Distribution -->
        <div class="report-card">
            <div class="report-card-header">
                <h2 class="report-card-title">👶 Pregnancy Stage Distribution</h2>
                <button class="download-btn" onclick="downloadChart('pregnancyChart', 'Pregnancy_Distribution')">
                    <span>📥</span> Download
                </button>
            </div>
            <div class="report-card-body">
                <div class="chart-wrapper">
                    <canvas id="pregnancyChart"></canvas>
                </div>
                <asp:GridView ID="gvPregnancyStages" runat="server" CssClass="report-table" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="TrimesterStage" HeaderText="Trimester" />
                        <asp:BoundField DataField="TotalWomen" HeaderText="Total Women" />
                        <asp:TemplateField HeaderText="Week Range">
                            <ItemTemplate>
                                Weeks <%# Eval("WeekRangeStart") %> - <%# Eval("WeekRangeEnd") %>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Percentage">
                            <ItemTemplate>
                                <div class="progress-bar-container">
                                    <div class="progress-bar-fill" style='width: <%# Eval("Percentage", "{0:F1}") %>%'></div>
                                </div>
                                <%# Eval("Percentage", "{0:F1}") %>%
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- REPORT 2: Emergency Events Analysis -->
        <div class="report-card">
            <div class="report-card-header">
                <h2 class="report-card-title">🚨 Emergency Events Analysis</h2>
                <button class="download-btn" onclick="downloadChart('emergencyStatusChart', 'Emergency_Status')">
                    <span>📥</span> Download
                </button>
            </div>
            <div class="report-card-body">
                <div class="charts-grid">
                    <div class="chart-wrapper">
                        <canvas id="emergencyStatusChart"></canvas>
                    </div>
                    <div class="chart-wrapper">
                        <canvas id="emergencyWeekChart"></canvas>
                    </div>
                </div>
                
                <h3 style="margin-top: 2rem; color: #1f2937;">High-Risk Emergency Cases</h3>
                <asp:GridView ID="gvHighRiskEmergencies" runat="server" CssClass="report-table" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="EmergencyID" HeaderText="ID" />
                        <asp:BoundField DataField="PatientName" HeaderText="Patient" />
                        <asp:BoundField DataField="PregnancyWeek" HeaderText="Week" />
                        <asp:TemplateField HeaderText="Risk Category">
                            <ItemTemplate>
                                <span class='risk-level <%# GetRiskClass(Eval("RiskCategory").ToString()) %>'>
                                    <%# Eval("RiskCategory") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:TemplateField HeaderText="Status">
                            <ItemTemplate>
                                <span class='badge <%# GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </ItemTemplate>
                        </asp:TemplateField>
                        <asp:BoundField DataField="TriggeredAt" HeaderText="Triggered At" DataFormatString="{0:dd MMM yyyy HH:mm}" />
                        <asp:TemplateField HeaderText="Response Time">
                            <ItemTemplate>
                                <%# Eval("ResponseTime") != null ? ((TimeSpan)Eval("ResponseTime")).TotalMinutes.ToString("F0") + " min" : "In Progress" %>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- REPORT 3: Community Engagement -->
        <div class="report-card">
            <div class="report-card-header">
                <h2 class="report-card-title">💬 Community Engagement Metrics</h2>
                <button class="download-btn" onclick="downloadCommunityReport()">
                    <span>📥</span> Download
                </button>
            </div>
            <div class="report-card-body">
                <div class="stats-grid">
                    <div class="stat-card">
                        <div class="stat-label">Total Chats</div>
                        <div class="stat-value"><asp:Label ID="lblCommunityChats" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Total Replies</div>
                        <div class="stat-value"><asp:Label ID="lblCommunityReplies" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Avg Posts/User</div>
                        <div class="stat-value"><asp:Label ID="lblAvgPosts" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Avg Replies/Post</div>
                        <div class="stat-value"><asp:Label ID="lblAvgReplies" runat="server" Text="0" /></div>
                    </div>
                </div>

                <h3 style="margin-top: 2rem; color: #1f2937;">Most Popular Topics</h3>
                <asp:GridView ID="gvPopularTopics" runat="server" CssClass="report-table" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="ChatID" HeaderText="Chat ID" />
                        <asp:BoundField DataField="ChatTopic" HeaderText="Topic" />
                        <asp:BoundField DataField="ReplyCount" HeaderText="Replies" />
                        <asp:BoundField DataField="UniqueParticipants" HeaderText="Participants" />
                        <asp:BoundField DataField="LastActivity" HeaderText="Last Activity" DataFormatString="{0:dd MMM yyyy}" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- REPORT 4: Downloads by Trimester -->
        <div class="report-card">
            <div class="report-card-header">
                <h2 class="report-card-title">📥 User Downloads Advice Analysis</h2>
                <button class="download-btn" onclick="downloadChart('downloadsChart', 'Downloads_By_Trimester')">
                    <span>📥</span> Download
                </button>
            </div>
            <div class="report-card-body">
                <div class="charts-grid">
                    <div class="chart-wrapper">
                        <canvas id="downloadsChart"></canvas>
                    </div>
                    <div class="chart-wrapper">
                        <canvas id="downloadsWeekChart"></canvas>
                    </div>
                </div>

                <div class="stats-grid" style="margin-top: 2rem;">
                    <div class="stat-card">
                        <div class="stat-label">Most Popular Trimester</div>
                        <div class="stat-value" style="font-size: 1.5rem;">
                            <asp:Label ID="lblPopularTrimester" runat="server" Text="N/A" />
                        </div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Unique Users</div>
                        <div class="stat-value"><asp:Label ID="lblUniqueDownloaders" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Downloads This Week</div>
                        <div class="stat-value"><asp:Label ID="lblDownloadsWeek" runat="server" Text="0" /></div>
                    </div>
                    <div class="stat-card">
                        <div class="stat-label">Downloads This Month</div>
                        <div class="stat-value"><asp:Label ID="lblDownloadsMonth" runat="server" Text="0" /></div>
                    </div>
                </div>

                <h3 style="margin-top: 2rem; color: #1f2937;">Downloads by Pregnancy Week Range</h3>
                <asp:GridView ID="gvDownloadsByWeek" runat="server" CssClass="report-table" AutoGenerateColumns="False">
                    <Columns>
                        <asp:BoundField DataField="WeekRange" HeaderText="Week Range" />
                        <asp:BoundField DataField="DownloadCount" HeaderText="Total Downloads" />
                        <asp:BoundField DataField="MostDownloadedContent" HeaderText="Most Downloaded Content" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

    </div>

    <!-- Hidden data for JavaScript -->
    <asp:HiddenField ID="hfPregnancyData" runat="server" />
    <asp:HiddenField ID="hfEmergencyStatusData" runat="server" />
    <asp:HiddenField ID="hfEmergencyWeekData" runat="server" />
    <asp:HiddenField ID="hfDownloadsData" runat="server" />
    <asp:HiddenField ID="hfDownloadsWeekData" runat="server" />

    <script>
        // Initialize all charts when page loads
        window.onload = function() {
            initializeCharts();
        };

        function initializeCharts() {
            createPregnancyChart();
            createEmergencyStatusChart();
            createEmergencyWeekChart();
            createDownloadsChart();
            createDownloadsWeekChart();
        }

        // Pregnancy Distribution Pie Chart
        function createPregnancyChart() {
            const data = JSON.parse(document.getElementById('<%= hfPregnancyData.ClientID %>').value || '[]');
            
            if (data.length === 0) return;

            const ctx = document.getElementById('pregnancyChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: data.map(d => d.TrimesterStage),
                    datasets: [{
                        data: data.map(d => d.TotalWomen),
                        backgroundColor: [
                            'rgba(99, 102, 241, 0.8)',
                            'rgba(139, 92, 246, 0.8)',
                            'rgba(168, 85, 247, 0.8)'
                        ],
                        borderWidth: 2,
                        borderColor: 'white'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                font: { size: 14 }
                            }
                        },
                        title: {
                            display: true,
                            text: 'Distribution by Trimester',
                            font: { size: 18, weight: 'bold' }
                        },
                        tooltip: {
                            callbacks: {
                                label: function(context) {
                                    const label = context.label || '';
                                    const value = context.parsed || 0;
                                    const total = context.dataset.data.reduce((a, b) => a + b, 0);
                                    const percentage = ((value / total) * 100).toFixed(1);
                                    return `${label}: ${value} (${percentage}%)`;
                                }
                            }
                        }
                    }
                }
            });
        }

        // Emergency Status Pie Chart
        function createEmergencyStatusChart() {
            const data = JSON.parse(document.getElementById('<%= hfEmergencyStatusData.ClientID %>').value || '[]');
            
            if (data.length === 0) return;

            const ctx = document.getElementById('emergencyStatusChart').getContext('2d');
            new Chart(ctx, {
                type: 'pie',
                data: {
                    labels: data.map(d => d.Status),
                    datasets: [{
                        data: data.map(d => d.Count),
                        backgroundColor: [
                            'rgba(251, 191, 36, 0.8)',
                            'rgba(59, 130, 246, 0.8)',
                            'rgba(139, 92, 246, 0.8)',
                            'rgba(16, 185, 129, 0.8)',
                            'rgba(107, 114, 128, 0.8)'
                        ],
                        borderWidth: 2,
                        borderColor: 'white'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 15,
                                font: { size: 12 }
                            }
                        },
                        title: {
                            display: true,
                            text: 'Emergencies by Status',
                            font: { size: 16, weight: 'bold' }
                        }
                    }
                }
            });
        }

        // Emergency by Week Bar Chart
        function createEmergencyWeekChart() {
            const data = JSON.parse(document.getElementById('<%= hfEmergencyWeekData.ClientID %>').value || '[]');
            
            if (data.length === 0) return;

            const ctx = document.getElementById('emergencyWeekChart').getContext('2d');
            new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: data.map(d => d.WeekRange),
                    datasets: [{
                        label: 'Emergency Count',
                        data: data.map(d => d.EmergencyCount),
                        backgroundColor: 'rgba(239, 68, 68, 0.8)',
                        borderColor: 'rgba(239, 68, 68, 1)',
                        borderWidth: 2
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false },
                        title: {
                            display: true,
                            text: 'Emergencies by Pregnancy Week Range',
                            font: { size: 16, weight: 'bold' }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: { stepSize: 1 }
                        }
                    }
                }
            });
        }

        // Downloads by Trimester Doughnut Chart
        function createDownloadsChart() {
            const data = JSON.parse(document.getElementById('<%= hfDownloadsData.ClientID %>').value || '[]');
            
            if (data.length === 0) return;

            const ctx = document.getElementById('downloadsChart').getContext('2d');
            new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: data.map(d => d.Trimester),
                    datasets: [{
                        data: data.map(d => d.DownloadCount),
                        backgroundColor: [
                            'rgba(245, 158, 11, 0.8)',
                            'rgba(59, 130, 246, 0.8)',
                            'rgba(16, 185, 129, 0.8)'
                        ],
                        borderWidth: 2,
                        borderColor: 'white'
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                font: { size: 14 }
                            }
                        },
                        title: {
                            display: true,
                            text: 'Downloads by Trimester',
                            font: { size: 18, weight: 'bold' }
                        }
                    }
                }
            });
        }

        // Downloads by Week Bar Chart
        function createDownloadsWeekChart() {
            const data = JSON.parse(document.getElementById('<%= hfDownloadsWeekData.ClientID %>').value || '[]');
            
            if (data.length === 0) return;

            const ctx = document.getElementById('downloadsWeekChart').getContext('2d');
            new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: data.map(d => `Weeks ${d.WeekRange}`),
                    datasets: [{
                        label: 'Downloads',
                        data: data.map(d => d.DownloadCount),
                        backgroundColor: 'rgba(99, 102, 241, 0.8)',
                        borderColor: 'rgba(99, 102, 241, 1)',
                        borderWidth: 2
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: { display: false },
                        title: {
                            display: true,
                            text: 'Downloads by Pregnancy Week Range',
                            font: { size: 16, weight: 'bold' }
                        }
                    },
                    scales: {
                        y: {
                            beginAtZero: true,
                            ticks: { stepSize: 1 }
                        }
                    }
                }
            });
        }

        // Download individual chart as image
        function downloadChart(chartId, filename) {
            const canvas = document.getElementById(chartId);
            const url = canvas.toDataURL('image/png');
            const link = document.createElement('a');
            link.download = `${filename}.png`;
            link.href = url;
            link.click();
        }

        // Download all reports as PDF
        function downloadAllReports() {
            alert('Generating comprehensive PDF report...\n\nThis will include all charts and tables.');
            
            // This would require jsPDF implementation
            // For now, we'll use browser print functionality
            window.print();
        }

        // Download community report
        function downloadCommunityReport() {
            alert('Downloading community engagement report...');
            window.print();
        }
    </script>
</asp:Content>
